Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797167403;
	b=piiH0dgyq2dzkofkhwtLKbqM/956e4RtL0UUzjbOUNepW8ERifN5KR5v6FQC2oveknTl
	 EhKLonS+oc8mIZPQbVipEckilmrE1AWLPOTkEWSUP6eurNMDlT62yjPED2qA6hnofcSM1
	 6IVIgyKl0d0hebQgqMOLK6JKRqvW3haIHfF8udIyVxCXpvGxaVeIpBUoRDxeLKHzerZec
	 YElGzVhj91cX36zlv8qcVf6YqOFxatEXK+LgpVyJj8GgBwwQoN7ZByDftn5jEPnqgoUbt
	 eqvI49Pxt4NLGJCwDQLWwRfbSV7rBzCSQDwRk69nbs14rjR1QHkO2amrJUjz5viZKbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797167403;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=i/zTy21HMA2eldBQ8e6aREpmwS0/snAXT8VcIylYLro=;
	b=jVMieQMtSHl+lSOc/pr9fRg1tU7UgwyEwb1W6OixsaeRgfLmQ7axhdvHo9nUAw8hRIHz
	 52GZ9hxDMKmzEQWFwRDK0WEylUVDuW/0wZVD4zWIvp4REzYu6N1+dqiDMzeDYfGEPubND
	 BlAad+N6gbB5J97gIBCfZom4PXGmPkaDgGTIdrNWY8JSQW7OGuMDBSvruL3hGZFP/Uix8
	 bT20i/ciPhzYLEZjsVGBKvhBDYA8NLUzSE8bLpL/iWt7FeuOkWS5MNqNS33J4pLA6BWs4
	 x50PdxBkgQAcsjZSjxoAZxOKFt4KrnFYubLRJz1tGIwmPDp+9w3kbDCeDL+1dtjPT3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XELdoO20;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.59
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012059.outbound.protection.outlook.com [52.101.43.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46028606A32E;
	Sun, 13 Dec 2026 13:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46028606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XELdoO20
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EeLDKosiusibR+EhVfKP58SMloBd0v3c+YPT1EAffjs+xnIJaq6kzivEORKHzHOX1feUJyW6ZJCe1m5zHgyDgk5wh8vFlq2GoxbI+seWmCrnyr5XgDaYOvqAO5T6/SNkTKwydbvK3hB4SG4wpS8VwKyVXj+Y60aHlpBDkVvDXIEdOt4pv8RR3vaDRhpKMXkcWxbXAlMQuvRKn8zPs+R34Pt4FxkEqiBrbgO0nkyfwqlOFrVe9kwqVrD0McZYnHMXUwQnjCuxF+eEqxVoSomwO4oTs+yzM6oerjU4MPFSqDL5Cs57swgk1ykc6mpqYETbrRf9vZMmG5e0TGHj22cQLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i/zTy21HMA2eldBQ8e6aREpmwS0/snAXT8VcIylYLro=;
 b=aJTPCE6F/v9BV5AIHBVL92P8zoNfsmAdMjwo3A5zQ7jLhFK4/jbbht25wakiDFgY+d6RAgJcPAhibt00VUhD7yH0gmHhIpYuYfwiJW/dVNZY/PyPifPDVe7SF+1X8hS1BWcJPkuPW9siTwnVy3QJJhuAjaK6+SXUJmTdO5BM5vYfxMZv86a9zQJWDHHdEv00wvGRNKxUaivlssHyTAaYaZ40gMS4CL3w57CVvsdiXRu9lfxxAEMD4UCCVSqPhRgjbZ+hB4+kfFaMkr4fhDbAz5/1spE9gphkTVnjIlWYLrnTapZWYpAcGRX5Y1QtIXlifxPzr3tneBayZhbR7iCSOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i/zTy21HMA2eldBQ8e6aREpmwS0/snAXT8VcIylYLro=;
 b=XELdoO20yyVcJJyKYeXOVMkJ5FpEUciDTqxtHWXZsCBplwm3nbslNIEcTCORIAIIy90kialPTLgKU+GYvJd+W+tjG3uqaC3BrfHQ9c9zsoLVxenpYogiQJhuxU7mQdFHBwy1jk5VMrxFb97DGx6pTQ0gXr/pc5QiTvdhk1K+WAA=
Received: from CH2PR11CA0009.namprd11.prod.outlook.com (2603:10b6:610:54::19)
 by SJ1PR12MB6338.namprd12.prod.outlook.com (2603:10b6:a03:455::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 13:09:59 +0000
Received: from CH2PEPF00016D4B.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::3) by CH2PR11CA0009.outlook.office365.com
 (2603:10b6:610:54::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Sun,
 13 Dec 2026 13:09:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH2PEPF00016D4B.mail.protection.outlook.com (10.167.244.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 13:09:59 +0000
Received: from airavat.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 18:03:33 -0600
From: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
To: <jikos@kernel.org>, <bentiss@kernel.org>
CC: <linux-input@vger.kernel.org>, Basavaraj Natikar
	<Basavaraj.Natikar@amd.com>, Gururaj Naik <gururajnaik166@gmail.com>,
	<stable@vger.kernel.org>
Subject: [PATCH] HID: amd_sfh: Use a 32-bit DMA mask in an identity IOMMU domain
Date: Sat, 12 Dec 2026 05:32:57 +0530
Message-ID: <20261212000257.264394-1-Basavaraj.Natikar@amd.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4B:EE_|SJ1PR12MB6338:EE_
X-MS-Office365-Filtering-Correlation-Id: cacb2cf5-2922-40b6-d3e1-08df591a641d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|11063799006|5023799004|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261021135927099003|261026121527099003|261026140227099003|261009223027099003|13003099007|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pzLcsESmcEP3QrZ6ufiahUoCyiXHCQ1XcsNOTAoHPQqVd85I2tZqPkjS9scAJbSqf2BPXxhzGOC02sdIv4lcjTE0yhZfSdas91BFYT01Snx27OIb/4v5t1HWo1WfLzrr1r0BQQDe4yfXSZuGD7ytq+KKkRgh8J16+Ccfut0IR92HI080Im2Dbv69hH2gpj18Vq1R5gtCg0AZ3ogZBvaO/mifEesc+I6AJTtdyq+wKly1NRh/IANfmiyyqi6jy62K8i+wE9P4ThE1nur4ubvHASvq+9O8aaxV1677XyjW8FnQiE8VlJVu8JPnAAtlkNfQ3kBHBB1icViUC7fdrkqJAQPDLRZh2hWs4OrW6oCazt8DBmfOrr9vhrST3oeilDoETlNOn2DFwKRIK2FLGGen6ikbXlj0lWsSlChEQuDQiR5zWmqqE8rNzIg8Y/otPoNFYOBnuHKki+BMTyQJFGUAxlGNc/WEFCYtYD3tPkVpEH5Wm13kplDP3WXTd7BTTrdpOSn0aDCtr+wviLsI4fIWetpUaIQ6DzyQpwGFuAHnGbg6Yhg1XGeeLNldl6ZSIeUVk5b9Y8i8GudkUadVsYfu9OwiZwR1IpBfG0E95Rv/cDnsxmxzYzIuKwDvmHM2UkGJ8xvwr0nL1krLgWRp/Buuqw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021135927099003)(261026121527099003)(261026140227099003)(261009223027099003)(13003099007)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lvJuWKAZmkqqG9jzmrZmfZuV0PcnHz4flHoEHWQDHqaeqt3DBlxRNjg77XICfIrojh6dxLX8en7Ls8/GsQwyT46aN9DIWvQOquOd4t0VS8Z1V3fh43dbLDgs1YkubRCtp5JyqveTi1GG3surTLv1YMQP+GbGrapXreVl+MoGDWVOTVgcmK8p3PJOkGILRFczxwXqaS1//Pe6tqtRF+pNDdO7poXeKcfPBTfnE+zAL+Oqgyn73B+4oiIzsisTcKFWUC/ysrFiKlT7q5WAhyMeFUlJrxJi28Ay+QyxAaWoT36h0b8oYyV+DDjrl+ITssVGP+o8CA1c5hQYABLMB8asjCQ2c3KT9FBd8GWxj16Tlz8OrAtxUBeX3ROIkJMsygM0yr36dpzmY5uyGgThzs8opVvcWxY1xaF+pz/XK8VnrTnoNCKxS4rzcJLnAJsC1h++
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 13:09:59.3034
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cacb2cf5-2922-40b6-d3e1-08df591a641d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4B.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6338

The MP2 sensor engine is programmed with the address of a coherent DMA
buffer. On some platforms the SFH PCI function shares an identity
(passthrough) IOMMU group with the GPU; in that domain the engine
receives untranslated physical addresses. On a system with memory above
4GB, dma_alloc_coherent() can then return a buffer beyond 4GB (e.g.
0x110ff9000), which the engine does not address correctly and corrupts
memory. This shows up as MCE hardware memory corruption faults and bad
swap entry panics.

In a translated (paging) IOMMU domain the DMA allocator keeps the IOVA
within the mask, so the 64-bit mask works and the problem is not seen.
The issue is therefore specific to the identity/passthrough (or no
IOMMU) case rather than to a particular MP2 generation.

The sensor buffers are tiny and gain nothing from being placed above
4GB, and coherent DMA was in fact 32-bit by default until it was switched
to 64-bit in commit c45d2b54cc73 ("HID: amd_sfh: Use
dma_set_mask_and_coherent()"). Restrict the mask to 32 bits when the
device is in an identity domain or has no IOMMU, matching how amdgpu
detects direct-mapped RAM, and keep the 64-bit mask for translated
domains.

Fixes: c45d2b54cc73 ("HID: amd_sfh: Use dma_set_mask_and_coherent()")
Reported-by: Gururaj Naik <gururajnaik166@gmail.com>
Closes: https://lore.kernel.org/all/20261211193323.4488-1-gururajnaik166@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index 443922bb2052..e9420092adc7 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -17,6 +17,7 @@
 #include <linux/idr.h>
 #include <linux/interrupt.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
+#include <linux/iommu.h>
 #include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/slab.h>
@@ -437,6 +438,8 @@ static void amd_sfh_remove(struct pci_dev *pdev)
 static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
 	struct amd_mp2_dev *privdata;
+	struct iommu_domain *dom;
+	u64 dma_mask = DMA_BIT_MASK(64);
 	int rc;
 
 	if (dmi_first_match(dmi_nodevs))
@@ -471,7 +474,21 @@ static int amd_mp2_pci_probe(struct pci_dev *pdev, const struct pci_device_id *i
 
 	privdata->mmio = pcim_iomap_table(pdev)[2];
 	pci_set_master(pdev);
-	rc = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(64));
+
+	/*
+	 * When the SFH PCI function is in an identity (passthrough) IOMMU
+	 * domain, or there is no IOMMU, the MP2 sensor engine is handed
+	 * untranslated physical addresses. On a system with memory above 4GB
+	 * a coherent buffer can then be placed beyond 4GB, which the engine
+	 * does not address correctly and corrupts memory. Restrict the mask
+	 * to 32 bits in that case; a translated domain keeps the allocation
+	 * in range, so the 64-bit mask is fine there.
+	 */
+	dom = iommu_get_domain_for_dev(&pdev->dev);
+	if (!dom || dom->type == IOMMU_DOMAIN_IDENTITY)
+		dma_mask = DMA_BIT_MASK(32);
+
+	rc = dma_set_mask_and_coherent(&pdev->dev, dma_mask);
 	if (rc) {
 		dev_err(&pdev->dev, "failed to set DMA mask\n");
 		return rc;

base-commit: f196c329e686b168ba5db982b1115f07ef7ddc0d
-- 
2.34.1

