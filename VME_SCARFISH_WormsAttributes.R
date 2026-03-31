library(worrms)
library(dplyr)
library(reactable)
library(htmlwidgets)



### SCARFISH SPECIES LIST ####

species_list_SCARFISH <- c(
  "Achiropsetta tricholepis", "Mancopsetta maculata", "Anotopterus pharao", 
  "Magnisudis prionosa", "Artedidraco mirus", "Dolloidraco longedorsalis", 
  "Pogonophryne marmorata", "Artedidraco skottsbergi", "Pogonophryne barsukovi", 
  "Pogonophryne permitini", "Pogonophryne scotti", "Bathydraco antarcticus", 
  "Bathydraco marri", "Gerlachea australis", "Gymnodraco acuticeps", 
  "Parachaenichthys charcoti", "Parachaenichthys georgianus", "Vomeridens infuscipinnis", 
  "Psilodraco breviceps", "Racovitzia glacialis", "Bathylagus antarcticus", 
  "Tylosurus acus", "Icichthys australis", "Chaenocephalus aceratus", 
  "Chaenodraco wilsoni", "Champsocephalus esox", "Channichthys rhinoceratus", 
  "Chionobathyscus dewitti", "Chionodraco hamatus", "Chionodraco myersi", 
  "Chionodraco rastrospinosus", "Cryodraco antarcticus", "Dacodraco hunteri", 
  "Neopagetopsis ionah", "Pagetopsis macropterus", "Pagetopsis maculata", 
  "Pseudochaenichthys georgianus", "Champsocephalus gunnari", "Zanclorhynchus spinifer", 
  "Micromesistius australis", "Paradiplospinus antarcticus", "Paradiplospinus gracilis", 
  "Harpagifer antarcticus", "Harpagifer georgianus", "Lampris guttatus", 
  "Lampris immaculatus", "Edentoliparis terraenovae", "Paraliparis antarcticus", 
  "Paraliparis meganchus", "Coryphaenoides armatus", "Macrourus caml", 
  "Macrourus carinatus", "Macrourus holotrachys", "Macrourus whitsoni", 
  "Antimora rostrata", "Halargyreus johnsonii", "Muraenolepis marmorata", 
  "Muraenolepis microps", "Muraenolepis orangiensis", "Muraenolepis evseenkoi", 
  "Notomuraenobathys microcephalus", "Electrona antarctica", "Electrona carlsbergi", 
  "Gymnoscopelus nicholsi", "Krefftichthys anderssoni", "Protomyctophum bolini", 
  "Protomyctophum choriodon", "Protomyctophum tenisoni", "Scopelosaurus hamiltoni", 
  "Aethotaxis mitopteryx", "Gobionotothen gibberifrons", "Nototheniops larseni", 
  "Lindbergichthys mizops", "Lepidonotothen squamifrons", "Lindbergichthys nudifrons", 
  "Notothenia coriiceps", "Notothenia neglecta", "Notothenia rossii", 
  "Nototheniops nybelini", "Paranotothenia magellanica", "Patagonotothen brevicauda", 
  "Patagonotothen guntheri", "Pleuragramma antarctica", "Trematomus bernacchii", 
  "Trematomus eulepidotus", "Trematomus hansoni", "Trematomus lepidorhinus", 
  "Trematomus loennbergii", "Trematomus newnesi", "Trematomus pennellii", 
  "Trematomus vicarius", "Dissostichus eleginoides", "Dissostichus mawsoni", 
  "Notolepis annulata", "Notolepis coatsi", "Benthalbella elongata", 
  "Benthalbella macropinna", "Bythaelurus canescens", "Histiobranchus bathybius", 
  "Melanostigma gelatinosum", "Pachycara brachycephalum", "Ophthalmolycus amberensis"
)

# Get attributes from the APHIA IDs
IDs_SCARFISH <- wm_name2id_(species_list_SCARFISH)
attr_data_SCARFISH <- wm_attr_data_(IDs_SCARFISH)
attr_display_SCARFISH <- attr_data_SCARFISH %>%
  select(AphiaID, measurementType, measurementValue, reference, qualitystatus)

# Make a key
scarfish_key <- data.frame(
  SpeciesName = names(IDs_SCARFISH),
  AphiaID = as.integer(unlist(IDs_SCARFISH)),
  stringsAsFactors = FALSE
)

# Join species names with attributes table
attr_display_named_scarfish <- scarfish_key %>%
  left_join(attr_display_SCARFISH, by = "AphiaID") %>%
  reactable()

saveWidget(attr_display_named_scarfish, "SCARFISH_attributes.html", selfcontained = TRUE)


#### VME SPECIES LIST ####

library(worrms)
library(dplyr)
library(reactable)
library(htmlwidgets)

IDs_VME <- c(
  22549, 1360, 22805, 13551, 1803, 106064, 146142, 1267,
  1363, 123081, 1821, 197021, 164811, 1806,
  1337, 22612, 51, 882, 1609360, 242196, 1819, 558,
  123586, 1839, 988, 736980, 607338, 106038, 123099,
  123155, 13552, 1065, 1609355, 1609357
)

# Get attributes from the APHIA IDs
attr_data_VME <- wm_attr_data_(IDs_VME)

attr_display_VME <- attr_data_VME %>%
  select(AphiaID, measurementType, measurementValue, reference, qualitystatus)

# Make a key (get species names from IDs)
names_VME <- wm_id2name_(IDs_VME)

vme_key <- data.frame(
  SpeciesName = unlist(names_VME),
  AphiaID = as.integer(unlist(IDs_VME)),
  stringsAsFactors = FALSE
)

# Join species names with attributes table
attr_display_named_VME <- vme_key %>%
  left_join(attr_display_VME, by = "AphiaID") %>%
  reactable()
attr_display_named_VME
# Save as html
my_table <- attr_display_named_VME <- attr_display_VME %>%
  left_join(vme_key, by = "AphiaID") %>%
  reactable()

saveWidget(attr_display_named_VME, "VME_attributes.html", selfcontained = TRUE)
