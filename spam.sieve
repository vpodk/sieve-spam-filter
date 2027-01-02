require ["fileinto"];

# Spam filter: send mail from listed sender domains to Spam.
# Copy this whole file into the custom Sieve filter box in your mail settings.
# Checks the domain of the sender address in From and X-Original-Sender.
if address :domain :is ["From", "X-Original-Sender"]
[
# 0-9
"12testers.cam",
# A
"abark.xyz",
"acquireyoupro.co",
"ajdmetaldesigns.com",
"ameexo.com",
"amplyfy.co",
"applogiq.org",
"askusapayments.com",
"autowisp.org",
# B
"bairesdev.com",
"bbfilebi.com",
"blicxsystems.com",
"businessmediums.net",
"buyfindaiagents.com",
# C
"camspyhq.com",
"captaingrowthfi.com",
"career-growth.co",
"chorusalphaleadcell.capital",
"codecrewflex.live",
"comms.trinet.com",
"congroupsas.com",
"customdevlab-expert.com",
# D
"deployrocketship.com",
# E
"email.td.org",
"epiqore.com",
"espinozabureau.co",
"evangelische-gesamtschule.de",
"everkerr.com",
# F
"fasttesters.online",
"fierceelectronics.com",
"findcmms.com",
"fluxframeclear.co",
"forgebuildhq.co",
"forgeloopnow.co",
"frozeniciclerealm.com",
# G
"getvolentemedia.co",
"gistiris.co",
"go.fierceelectronics.com",
"gocrestmontcapital131.com",
"gotrynotes.co",
"greenwaldllp.com",
"growthhqyou.co",
# H
"harnham.com",
"harvestmere.info",
"hello.storeep.com",
"hellospiralpoint.com",
"highlogic.pro",
"hqtrancheus.co",
"hub-inform-tag.com",
# I
"ifline.com",
"inform-emails-world.com",
"inform-instantly-tag.com",
"informworldemails.com",
"ipsmerchline.com",
"ironbridgehq.pro",
# J
"joinleadobase.com",
"jvp.blicxsystems.com",
# K
"kika.nl",
# L
"leadgetcore.com",
"legacypntfounders.com",
"lexxsolution.com",
# M
"mediabrains.com",
"mediabuyingnow.site",
"merrimanlodge.com",
# N
"nashcrest.com",
"nerasventurepr.biz",
"newellfields.com",
"nowtryterm.co",
# O
"office.bryanhouse.co",
"optimizifyai.space",
# P
"parkerdewey.com",
"pro.fresnoroundtable.co",
# R
"revenueconvert.com",
"rippling.com",
"rollupyouthe.co",
# S
"slateglenholdings.com",
"spenzmedia.com",
"sporthorsetherapy.com",
"sprucefinanceinsights.site",
"sthree.com",
"swaglift.info",
# T
"taginformcloud.com",
"teamxlr8ai.org",
"tecnolamp.com.br",
"thepartnerpro.co",
"trybridgelab.co",
"trypulsewise.com",
"trysecuredgo.co",
"tryvolentemedia.co",
"two.highgate.pro",
# U
"usnowsyndicate.co",
"ussyndicateusa.co",
# V
"vcscalifornia.com",
# W
"wealthlegacyadvisory.com",
"whitlockworks.co",
# Y
"ytseoer.com"]
{
  fileinto "Spam";
}
