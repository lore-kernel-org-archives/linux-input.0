Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.33.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922138;
	b=AI5nyu4GVuvnIT0Fvrx4LGltQFhhU5xG4n1++cC2M5CgQ0ODGXL+0GPLkBOmQFNk7V7s
	 RGrC0ZymFUAer1amQfkPZhVSAMyEwUYPZGC99A0bdFViNDd5s281g4WwOBeEmoZyyRZ1j
	 leNKCKSdClIVmxuxZjLC3MhzNZMqxLZbsjlKVwKQ2pKGRW2pE4cwOaWYQxvQcbR8/kBGY
	 mnD8GQYAB7VhilP4rHxyzwXIjzrGa6zS/j0PCwcC0deXfeuKqahdA82j62sIuk8oRY7s1
	 q44p3w+48mebsXxic/IqTwIrvOhM1R7Dx7nDwStca7Ni8uLCUViTwPLl/yTIext/nSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922138;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=dC2lv90mwYRWsJS98qONHbONU2IwutkV/cnkiGk5zcU=;
	b=S9sxRM4LE0d84JG9fwb0Y75upZxKZ8+ckiDD27SXcXjBxgkde66pLGgYcrX6TDDq7LVn
	 u932JQfdFSLn3r7OJQCKZawVTGQCtVc/+gfyoEUVG0grO5wfDKfe2+jodQMaqHjuk41qQ
	 nSSaTHBSdxDkCKIYQFrUdkXF5jBEe30TxJNs9M3CTCVrCFTeTx799QR60lwz24Am/u8gW
	 kwj6LbfuPO3hmzwvANjzXS1qBWedFTKUBPSVNyqXdYQTwkwfoPM8BaJwO2p4mz5JahGxk
	 SWft9CQFS0DOys1SfhiRMnriTgHDzUC23OCi9xMCwa30Tzry1846hu7k3sM6bSD68aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.33.202
Received: from 13.mo561.mail-out.ovh.net (13.mo561.mail-out.ovh.net [188.165.33.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AAF606A68D
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AAF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director7.ghost.mail-out.ovh.net (unknown [10.110.37.17])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4k1srJ6Nvhz5wQl
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 20:35:28 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-6qr2b (unknown [10.109.254.51])
	by director7.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 938FBC00FB;
	Sat,  2 Jan 2027 20:35:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.103])
	by ghost-submission-5ff4cb4fd7-6qr2b with ESMTPSA
	id k/erIY5fOWsgIwgAMpkrLg:T6
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 20:35:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-103G005e7981364-d5f0-406a-8fc3-db4d7f322e9f,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v5 5/8] iio: core: Widen channel info_mask bitmaps to u64
Date: Sat,  2 Jan 2027 21:35:41 +0100
Message-ID: <20270102203544.8354-6-ardox@axos-project.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102203544.8354-1-ardox@axos-project.com>
References: <20270102203544.8354-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 6886003833067924202
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE+h53HAFchd2jz1R6PHUHHWTYkSIBirp6jITZ1RkcS7kuAGA9swryOiZ3OGd7zLlLpIrIK5Sdk9sqzdawlBflKalxP7eaANXsv7vPra6mX83lbP1l1AmuoH3QI38kW4pvboV0Rk4nJ/wXCn4oEYCegnMJxa6M8DgUYMpwrHL6nZuigk+oP5gb09OPQGAU+b6M3m0IrI28GkZuaTf6K62KgDgJ+Oa/CQVROru0D7E4X0DY+tinUwl3r1I8fCF1PM16Kydq2rDLYVIijHnABhylprgvN4bErtkkl/zKxCyBzBFexjiBFuZxpkod+XeWrzreW9C6YdzUx61qsmvLN8U2darOKteLf8kY+DhHhL716uqtFnDdCrtkMj4o+V0QQnrRperj6tdpXAgVtcQuLSncz2ehrsOybWjAglDfYqXZeHjodBm3csoGEoJuKr3mJ8wSn/Djc/n10vuq4pjaF+zv4b3QYpHLMP/dsITx0hXvXdWdq3nkSEMXZlmkHleVBak2dJC8ZkT78F7l39RDZjyVYHxXqtn3/oXwODKz5Ia/FetfJTtz8ytEQyuUVwe2uIOHUhMkmLFC3/vx8FQhhCmuVTZWRUI0U3v1WcXJYcLYJ4/c/OPi8ztN9yLftrdy51KpV9qk/GGDBVeo49GyGqQbOXMxbpQhAtmL375Qiol7Olw
DKIM-Signature: a=rsa-sha256; bh=dC2lv90mwYRWsJS98qONHbONU2IwutkV/cnkiGk5zcU=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798922128; v=1;
 b=wdi9YI5GbKYC/a1F8sldHN29PxW5NEyLWGN8vA8iWvMyS/7yH7XN9KlXL1ICVPtJaa8E3xAj
 toLgcSZJ2o7HzUv11fk+6xctVZTl8OQ16LMmVKMxcjfdZxu3ApQPdpJG6TxF82dqxeDpY+ZI/2F
 ZOEJjrYJRnVYncOm9WpJC9js2bBsDLVvogN6UwxtZ31RTECNXDnOGq+KUn4/ArSg6YN7bkaGMDh
 yT57fR2AVyp9RqA7aEHkynUz471yRW8wJ1PgtVdp/2uWPUgv3D+R5DPqHAp+0oIa+tLgmt7EnYO
 ufcFVtebuulvbk4ID1vXBs/PJC/HYjz625R73/ja73bnQ==

enum iio_chan_info_enum currently defines 32 entries (0..31, up to
IIO_CHAN_INFO_POWERFACTOR), filling a 32-bit unsigned long on 32-bit
architectures.

Widen the info_mask_* fields in struct iio_chan_spec from unsigned long
to u64, use BIT_ULL() in iio_channel_has_info() and
iio_channel_has_available(), convert the 64-bit masks via
bitmap_from_u64() when registering channel sysfs attributes, and update
the four drivers that used unsigned long bitops directly on info_mask_*
fields so new IIO_CHAN_INFO_* entries beyond bit 31 work across 32-bit
and 64-bit architectures.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/iio/adc/ad7476.c        |  4 ++--
 drivers/iio/adc/max11410.c      |  8 ++++----
 drivers/iio/dac/ltc2664.c       |  4 ++--
 drivers/iio/dac/ltc2688.c       |  4 ++--
 drivers/iio/industrialio-core.c | 29 +++++++++++++++++------------
 include/linux/iio/iio.h         | 33 +++++++++++++++++----------------
 6 files changed, 44 insertions(+), 38 deletions(-)

diff --git a/drivers/iio/adc/ad7476.c b/drivers/iio/adc/ad7476.c
index c007f453a..ca9aa78f0 100644
--- a/drivers/iio/adc/ad7476.c
+++ b/drivers/iio/adc/ad7476.c
@@ -379,8 +379,8 @@ static int ad7476_probe(struct spi_device *spi)
 	for (i = 0; i < ARRAY_SIZE(st->channel); i++) {
 		st->channel[i] = st->chip_info->channel[i];
 		if (st->convst_gpio)
-			__set_bit(IIO_CHAN_INFO_RAW,
-				  &st->channel[i].info_mask_separate);
+			st->channel[i].info_mask_separate |=
+				BIT_ULL(IIO_CHAN_INFO_RAW);
 	}
 
 	st->spi = spi;
diff --git a/drivers/iio/adc/max11410.c b/drivers/iio/adc/max11410.c
index 23ae684cf..1c18b3d84 100644
--- a/drivers/iio/adc/max11410.c
+++ b/drivers/iio/adc/max11410.c
@@ -777,8 +777,8 @@ static int max11410_parse_channels(struct max11410_state *st,
 
 		/* Enable scale_available property if input mode is PGA */
 		if (sig_path == MAX11410_PGA_SIG_PATH_PGA) {
-			__set_bit(IIO_CHAN_INFO_SCALE,
-				  &chanspec.info_mask_separate_available);
+			chanspec.info_mask_separate_available |=
+				BIT_ULL(IIO_CHAN_INFO_SCALE);
 			cfg->scale_avail = devm_kcalloc(dev, MAX11410_SCALE_AVAIL_SIZE * 2,
 							sizeof(*cfg->scale_avail),
 							GFP_KERNEL);
@@ -791,8 +791,8 @@ static int max11410_parse_channels(struct max11410_state *st,
 				cfg->scale_avail[2 * i + 1] = chanspec.scan_type.realbits;
 			}
 		} else {
-			__clear_bit(IIO_CHAN_INFO_SCALE,
-				    &chanspec.info_mask_separate_available);
+			chanspec.info_mask_separate_available &=
+				~BIT_ULL(IIO_CHAN_INFO_SCALE);
 		}
 
 		chanspec.address = chan_idx;
diff --git a/drivers/iio/dac/ltc2664.c b/drivers/iio/dac/ltc2664.c
index 35bec55eb..6cfb396d5 100644
--- a/drivers/iio/dac/ltc2664.c
+++ b/drivers/iio/dac/ltc2664.c
@@ -566,8 +566,8 @@ static int ltc2664_channel_config(struct ltc2664_state *st)
 			 * Clear IIO_CHAN_INFO_RAW bit as toggle channels expose
 			 * out_voltage/current_raw{0|1} files.
 			 */
-			__clear_bit(IIO_CHAN_INFO_RAW,
-				    &st->iio_channels[reg].info_mask_separate);
+			st->iio_channels[reg].info_mask_separate &=
+				~BIT_ULL(IIO_CHAN_INFO_RAW);
 		}
 
 		chan->raw[0] = ltc2664_mspan_lut[mspan][1];
diff --git a/drivers/iio/dac/ltc2688.c b/drivers/iio/dac/ltc2688.c
index 0301bb7dc..ea278310a 100644
--- a/drivers/iio/dac/ltc2688.c
+++ b/drivers/iio/dac/ltc2688.c
@@ -765,8 +765,8 @@ static int ltc2688_channel_config(struct ltc2688_state *st)
 			 * Clear IIO_CHAN_INFO_RAW bit as toggle channels expose
 			 * out_voltage_raw{0|1} files.
 			 */
-			__clear_bit(IIO_CHAN_INFO_RAW,
-				    &st->iio_chan[reg].info_mask_separate);
+			st->iio_chan[reg].info_mask_separate &=
+				~BIT_ULL(IIO_CHAN_INFO_RAW);
 		}
 
 		ret = fwnode_property_read_u32_array(child, "adi,output-range-microvolt",
diff --git a/drivers/iio/industrialio-core.c b/drivers/iio/industrialio-core.c
index 767a77946..a1acbf6ee 100644
--- a/drivers/iio/industrialio-core.c
+++ b/drivers/iio/industrialio-core.c
@@ -10,6 +10,7 @@
 #define pr_fmt(fmt) "iio-core: " fmt
 
 #include <linux/anon_inodes.h>
+#include <linux/bitmap.h>
 #include <linux/cdev.h>
 #include <linux/cleanup.h>
 #include <linux/debugfs.h>
@@ -1284,12 +1285,14 @@ static int iio_device_add_channel_label(struct iio_dev *indio_dev,
 static int iio_device_add_info_mask_type(struct iio_dev *indio_dev,
 					 struct iio_chan_spec const *chan,
 					 enum iio_shared_by shared_by,
-					 const unsigned long *infomask)
+					 u64 infomask)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
+	DECLARE_BITMAP(mask, 64);
 	int i, ret, attrcount = 0;
 
-	for_each_set_bit(i, infomask, sizeof(*infomask)*8) {
+	bitmap_from_u64(mask, infomask);
+	for_each_set_bit(i, mask, 64) {
 		if (i >= ARRAY_SIZE(iio_chan_info_postfix))
 			return -EINVAL;
 		ret = __iio_add_chan_devattr(iio_chan_info_postfix[i],
@@ -1314,13 +1317,15 @@ static int iio_device_add_info_mask_type(struct iio_dev *indio_dev,
 static int iio_device_add_info_mask_type_avail(struct iio_dev *indio_dev,
 					       struct iio_chan_spec const *chan,
 					       enum iio_shared_by shared_by,
-					       const unsigned long *infomask)
+					       u64 infomask)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
+	DECLARE_BITMAP(mask, 64);
 	int i, ret, attrcount = 0;
 	char *avail_postfix;
 
-	for_each_set_bit(i, infomask, sizeof(*infomask) * 8) {
+	bitmap_from_u64(mask, infomask);
+	for_each_set_bit(i, mask, 64) {
 		if (i >= ARRAY_SIZE(iio_chan_info_postfix))
 			return -EINVAL;
 		avail_postfix = kasprintf(GFP_KERNEL,
@@ -1360,56 +1365,56 @@ static int iio_device_add_channel_sysfs(struct iio_dev *indio_dev,
 		return 0;
 	ret = iio_device_add_info_mask_type(indio_dev, chan,
 					    IIO_SEPARATE,
-					    &chan->info_mask_separate);
+					    chan->info_mask_separate);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
 
 	ret = iio_device_add_info_mask_type_avail(indio_dev, chan,
 						  IIO_SEPARATE,
-						  &chan->info_mask_separate_available);
+						  chan->info_mask_separate_available);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
 
 	ret = iio_device_add_info_mask_type(indio_dev, chan,
 					    IIO_SHARED_BY_TYPE,
-					    &chan->info_mask_shared_by_type);
+					    chan->info_mask_shared_by_type);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
 
 	ret = iio_device_add_info_mask_type_avail(indio_dev, chan,
 						  IIO_SHARED_BY_TYPE,
-						  &chan->info_mask_shared_by_type_available);
+						  chan->info_mask_shared_by_type_available);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
 
 	ret = iio_device_add_info_mask_type(indio_dev, chan,
 					    IIO_SHARED_BY_DIR,
-					    &chan->info_mask_shared_by_dir);
+					    chan->info_mask_shared_by_dir);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
 
 	ret = iio_device_add_info_mask_type_avail(indio_dev, chan,
 						  IIO_SHARED_BY_DIR,
-						  &chan->info_mask_shared_by_dir_available);
+						  chan->info_mask_shared_by_dir_available);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
 
 	ret = iio_device_add_info_mask_type(indio_dev, chan,
 					    IIO_SHARED_BY_ALL,
-					    &chan->info_mask_shared_by_all);
+					    chan->info_mask_shared_by_all);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
 
 	ret = iio_device_add_info_mask_type_avail(indio_dev, chan,
 						  IIO_SHARED_BY_ALL,
-						  &chan->info_mask_shared_by_all_available);
+						  chan->info_mask_shared_by_all_available);
 	if (ret < 0)
 		return ret;
 	attrcount += ret;
diff --git a/include/linux/iio/iio.h b/include/linux/iio/iio.h
index 711c00f67..796446629 100644
--- a/include/linux/iio/iio.h
+++ b/include/linux/iio/iio.h
@@ -8,6 +8,7 @@
 #define _INDUSTRIAL_IO_H_
 
 #include <linux/align.h>
+#include <linux/bits.h>
 #include <linux/device.h>
 #include <linux/cdev.h>
 #include <linux/cleanup.h>
@@ -298,14 +299,14 @@ struct iio_chan_spec {
 			unsigned int num_ext_scan_type;
 		};
 	};
-	unsigned long			info_mask_separate;
-	unsigned long			info_mask_separate_available;
-	unsigned long			info_mask_shared_by_type;
-	unsigned long			info_mask_shared_by_type_available;
-	unsigned long			info_mask_shared_by_dir;
-	unsigned long			info_mask_shared_by_dir_available;
-	unsigned long			info_mask_shared_by_all;
-	unsigned long			info_mask_shared_by_all_available;
+	u64				info_mask_separate;
+	u64				info_mask_separate_available;
+	u64				info_mask_shared_by_type;
+	u64				info_mask_shared_by_type_available;
+	u64				info_mask_shared_by_dir;
+	u64				info_mask_shared_by_dir_available;
+	u64				info_mask_shared_by_all;
+	u64				info_mask_shared_by_all_available;
 	const struct iio_event_spec *event_spec;
 	unsigned int		num_event_specs;
 	const struct iio_chan_spec_ext_info *ext_info;
@@ -330,10 +331,10 @@ struct iio_chan_spec {
 static inline bool iio_channel_has_info(const struct iio_chan_spec *chan,
 	enum iio_chan_info_enum type)
 {
-	return (chan->info_mask_separate & BIT(type)) |
-		(chan->info_mask_shared_by_type & BIT(type)) |
-		(chan->info_mask_shared_by_dir & BIT(type)) |
-		(chan->info_mask_shared_by_all & BIT(type));
+	return (chan->info_mask_separate & BIT_ULL(type)) |
+		(chan->info_mask_shared_by_type & BIT_ULL(type)) |
+		(chan->info_mask_shared_by_dir & BIT_ULL(type)) |
+		(chan->info_mask_shared_by_all & BIT_ULL(type));
 }
 
 /**
@@ -347,10 +348,10 @@ static inline bool iio_channel_has_info(const struct iio_chan_spec *chan,
 static inline bool iio_channel_has_available(const struct iio_chan_spec *chan,
 					     enum iio_chan_info_enum type)
 {
-	return (chan->info_mask_separate_available & BIT(type)) |
-		(chan->info_mask_shared_by_type_available & BIT(type)) |
-		(chan->info_mask_shared_by_dir_available & BIT(type)) |
-		(chan->info_mask_shared_by_all_available & BIT(type));
+	return (chan->info_mask_separate_available & BIT_ULL(type)) |
+		(chan->info_mask_shared_by_type_available & BIT_ULL(type)) |
+		(chan->info_mask_shared_by_dir_available & BIT_ULL(type)) |
+		(chan->info_mask_shared_by_all_available & BIT_ULL(type));
 }
 
 #define IIO_CHAN_SOFT_TIMESTAMP(_si) (struct iio_chan_spec) {		\
-- 
2.98.0

