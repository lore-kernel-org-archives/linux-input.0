Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650730;
	b=puRo5LCbf7wwBpRWmXKaGltB6WRXVu9hzsvzN9To3npjdw0Dp3tD823QDgASItQEt8pg
	 Ofgi792NlUWVZPD3DifmWhUioKYKF8EmmircOwn5Vf2lnNIJwjn6AQctizDahJN3AlbPK
	 DRxN9kXo/IG+hhzSQHal7psn5KDytNQBmot01/H50XrSGbnav+1qRh0HbsdsSgm8ZZRPL
	 SVBaCTOq0tFP5zsss13WXu8MOAKI+JwK9DycmEIPAo9/eBCCcijKQsDnZ0Fn5J5IloSEy
	 jBmooL515W2FyfIZmY5/YhNFqA75AqCl2qKkJSKYykGxhBlSKbKqn4ZNwrF8p4+vEjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650730;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=KW7Lo93XNGiqA4Ec5U2VoXvGkwtAkckRJNeof/6rLqE=;
	b=AcUfsTNIrK3isxdlIwiYR14HUaC8voUOEL5a785ka9SolHBHtO06OnZaQwUd22LYS8Hq
	 a/mt1rSFRZR24a8NDpJsIn7vsCpL1kPq8JGX6gBAvKM4IKViFmlnALc2Vq9/136KaztVf
	 HI1mI8eBd4zXpp3FatoQmoxIhsanrpQQVW6WiSPCMeNuFnECwggCygvKcy71evKx7pt6s
	 V4ilMWk/Fvy2t9g6/2smnZ07oz7k1hPe8bQSdyo6HUKgsJgcxj3KvHFhG9IJ/LiDzftm7
	 s5X915e5yvWXWDNmIGU7g0l0eOLuNLCu0iOyapqpco2X0+3Ddbp+KCEqiKaYzJRK+PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=TJGzYqf5;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC90606A32D;
	Sat, 19 Dec 2026 03:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC90606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=TJGzYqf5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=KW7Lo93XNGiqA4Ec5U2VoXvGkwtAkckRJNeof/6rLqE=; b=TJGzYqf5deXeHMwJ/2ffFKWb5c
	aQvKfc3PZmMMtlXR8+maJqAnmnUYkfAj7+82tk6gE4FYa8PuPNDmE/fI3uLqXRwxwISPlECMPll9i
	a4tXM2lcQTf0lFU7Ni2BWHQVmMjpbHxcKarR2/doUuZQBFc6WK0hmgxD8itn1jJ/8CITdRqqkT/F2
	utg/ScC3aZftRXL4SBI0q+9UxqpsQ8JCOqCt0X7JaaL7uxGSORQ4J+dgocoRjPhB6uAPRM58LuyMI
	uh2Bna9wU9q1K8bu+iu3hmUhGQAdxXnar9YAv0DPnbs8nI73W7P5wgrg8yKzRrAKeC8FsjueCY5i3
	j21n98Sg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xel4V-000zB3-1V;
	Sat, 19 Dec 2026 03:25:24 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 1/2] HID: intel-thc-hid: intel-thc: Restore PRD tables after DMA reset
Date: Sat, 19 Dec 2026 11:25:07 +0800
Message-ID: <20261219032508.11-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261219032508.11-1-emfox@debian.org>
References: <20261219032508.11-1-emfox@debian.org>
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
X-Debian-User: emfox

The controller updates receive PRD entries with the actual frame
length and marks the last entry of each frame. The driver restores the
entries to their original capacity before the engine reads them again.

A DMA reset rewinds the ring pointers without restoring the PRD
entries. If a queued frame was not read, its entries remain shortened.
A later frame may then exceed the available capacity, causing a buffer
overrun and another DMA reset. Since the reset leaves the entries
unchanged, the error can repeat.

Rebuild the receive PRD tables before restarting DMA so that each
entry again describes the full buffer capacity.

Specifically, rebuild the RxDMA tables during DMA configuration and
when an SWDMA transfer completes. Before starting SWDMA, wait for that
engine to stop and rebuild its table as well. Skip disabled channels
and channels whose tables have been released.

The threaded interrupt handler can read the ring while the tables or
DMA pointers are being reset. Add a PRD mutex to protect ring reads
against table rebuilds, engine start and stop, pointer resets and
buffer release. When both locks are held, take the PRD mutex inside
the bus lock.

After a pointer reset, the ring can appear non-empty even though no
new frame has been written. Track each channel as THC_DMA_NONE,
THC_DMA_ENABLED, or THC_DMA_STARTED, and allow ring reads only while it
is THC_DMA_STARTED. Update and check the state under the PRD mutex,
and read back the control register before publishing THC_DMA_STARTED.

Fixes: a688404b2e20 ("HID: intel-thc-hid: intel-thc: Add THC DMA interfaces")
Signed-off-by: Emfox Zhou <emfox@debian.org>
Reviewed-by: Even Xu <even.xu@intel.com>
---
 .../intel-thc-hid/intel-thc/intel-thc-dma.c   | 116 +++++++++++++++---
 .../intel-thc-hid/intel-thc/intel-thc-dma.h   |  15 ++-
 2 files changed, 116 insertions(+), 15 deletions(-)

diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
index ff5d145b45..58ed07488c 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.c
@@ -16,7 +16,7 @@ static void dma_set_prd_base_addr(struct thc_device *dev, u64 physical_addr,
 {
 	u32 addr_high, addr_low;
 
-	if (!dma_config->is_enabled)
+	if (dma_config->state == THC_DMA_NONE)
 		return;
 
 	addr_high = upper_32_bits(physical_addr);
@@ -30,10 +30,20 @@ static void dma_set_start_bit(struct thc_device *dev,
 			      struct thc_dma_configuration *dma_config)
 {
 	u32 ctrl, mask, mbits, data, offset;
+	bool is_rx;
 
-	if (!dma_config->is_enabled)
+	if (dma_config->state == THC_DMA_NONE)
 		return;
 
+	/*
+	 * Arm and publish under the lock the read path takes: a ring that was
+	 * just rewound still reads as non-empty, so a reader in between would
+	 * copy an entry the engine never wrote. TxDMA reads no ring.
+	 */
+	is_rx = dma_config->dma_channel != THC_TXDMA;
+	if (is_rx)
+		mutex_lock(&dev->dma_ctx->prd_lock);
+
 	switch (dma_config->dma_channel) {
 	case THC_RXDMA1:
 	case THC_RXDMA2:
@@ -92,6 +102,17 @@ static void dma_set_start_bit(struct thc_device *dev,
 	default:
 		break;
 	}
+
+	if (is_rx) {
+		/*
+		 * The mutex orders the flag, not the write to the device:
+		 * read the register back so the arming lands first.
+		 */
+		regmap_read(dev->thc_regmap, dma_config->dma_cntrl, &ctrl);
+
+		WRITE_ONCE(dma_config->state, THC_DMA_STARTED);
+		mutex_unlock(&dev->dma_ctx->prd_lock);
+	}
 }
 
 static void dma_set_prd_control(struct thc_device *dev, u8 entry_count, u8 cb_depth,
@@ -99,7 +120,7 @@ static void dma_set_prd_control(struct thc_device *dev, u8 entry_count, u8 cb_de
 {
 	u32 ctrl, mask;
 
-	if (!dma_config->is_enabled)
+	if (dma_config->state == THC_DMA_NONE)
 		return;
 
 	if (dma_config->dma_channel == THC_TXDMA) {
@@ -119,7 +140,7 @@ static void dma_clear_prd_control(struct thc_device *dev,
 {
 	u32 mask;
 
-	if (!dma_config->is_enabled)
+	if (dma_config->state == THC_DMA_NONE)
 		return;
 
 	if (dma_config->dma_channel == THC_TXDMA)
@@ -179,7 +200,8 @@ static void dma_set_max_packet_size(struct thc_device *dev, size_t size,
 {
 	if (size) {
 		dma_config->max_packet_size = ALIGN(size, SZ_4K);
-		dma_config->is_enabled = true;
+		if (dma_config->state == THC_DMA_NONE)
+			WRITE_ONCE(dma_config->state, THC_DMA_ENABLED);
 	}
 }
 
@@ -211,12 +233,27 @@ static void thc_copy_sgls_to_prd(struct thc_device *dev,
 {
 	unsigned int i;
 
+	guard(mutex)(&dev->dma_ctx->prd_lock);
+
+	if (config->state == THC_DMA_NONE || !config->prd_tbls)
+		return;
+
 	memset(config->prd_tbls, 0, array_size(PRD_TABLE_SIZE, config->prd_tbl_num));
 
 	for (i = 0; i < config->prd_tbl_num; i++)
 		thc_copy_one_sgl_to_prd(dev, config, i);
 }
 
+/*
+ * A frame that is never read leaves its entry short, and the engine reads
+ * the table again on every start: put the capacity back.
+ */
+static void thc_rebuild_rx_prd(struct thc_device *dev)
+{
+	thc_copy_sgls_to_prd(dev, &dev->dma_ctx->dma_config[THC_RXDMA1]);
+	thc_copy_sgls_to_prd(dev, &dev->dma_ctx->dma_config[THC_RXDMA2]);
+}
+
 static int setup_dma_buffers(struct thc_device *dev,
 			     struct thc_dma_configuration *config,
 			     enum dma_data_direction dir)
@@ -228,7 +265,7 @@ static int setup_dma_buffers(struct thc_device *dev,
 	size_t buf_sz;
 	int count;
 
-	if (!config->is_enabled)
+	if (config->state == THC_DMA_NONE)
 		return 0;
 
 	memset(config->sgls, 0, sizeof(config->sgls));
@@ -266,6 +303,17 @@ static int setup_dma_buffers(struct thc_device *dev,
 
 static void thc_reset_dma_settings(struct thc_device *dev)
 {
+	struct thc_dma_context *dma_ctx = dev->dma_ctx;
+	int chan;
+
+	guard(mutex)(&dma_ctx->prd_lock);
+
+	/* The rewind below discards the queue, so no read may start. */
+	for (chan = 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
+		if (READ_ONCE(dma_ctx->dma_config[chan].state) == THC_DMA_STARTED)
+			WRITE_ONCE(dma_ctx->dma_config[chan].state, THC_DMA_ENABLED);
+	}
+
 	/* Stop all DMA channels and reset DMA read pointers */
 	regmap_write_bits(dev->thc_regmap, THC_M_PRT_READ_DMA_CNTRL_1_OFFSET,
 			  THC_M_PRT_READ_DMA_CNTRL_START, 0);
@@ -293,7 +341,7 @@ static void release_dma_buffers(struct thc_device *dev,
 	size_t prd_tbls_size = array_size(PRD_TABLE_SIZE, config->prd_tbl_num);
 	unsigned int i;
 
-	if (!config->is_enabled)
+	if (config->state == THC_DMA_NONE)
 		return;
 
 	for (i = 0; i < config->prd_tbl_num; i++) {
@@ -316,6 +364,8 @@ static void release_dma_buffers(struct thc_device *dev,
 		config->prd_tbls = NULL;
 		config->prd_tbls_dma_handle = 0;
 	}
+
+	WRITE_ONCE(config->state, THC_DMA_NONE);
 }
 
 struct thc_dma_context *thc_dma_init(struct thc_device *dev)
@@ -327,6 +377,7 @@ struct thc_dma_context *thc_dma_init(struct thc_device *dev)
 		return NULL;
 
 	dev->dma_ctx = dma_ctx;
+	mutex_init(&dma_ctx->prd_lock);
 
 	dma_ctx->dma_config[THC_RXDMA1].dma_channel = THC_RXDMA1;
 	dma_ctx->dma_config[THC_RXDMA2].dma_channel = THC_RXDMA2;
@@ -441,6 +492,8 @@ void thc_dma_release(struct thc_device *dev)
 {
 	int chan;
 
+	guard(mutex)(&dev->dma_ctx->prd_lock);
+
 	for (chan = 0; chan < MAX_THC_DMA_CHANNEL; chan++)
 		release_dma_buffers(dev, &dev->dma_ctx->dma_config[chan]);
 }
@@ -484,13 +537,15 @@ int thc_dma_configure(struct thc_device *dev)
 	struct thc_dma_context *dma_ctx = dev->dma_ctx;
 	int chan;
 
-	thc_reset_dma_settings(dev);
-
 	if (!dma_ctx) {
 		dev_err_once(dev->dev, "Cannot do DMA configure because DMA context is NULL\n");
 		return -EINVAL;
 	}
 
+	thc_reset_dma_settings(dev);
+
+	thc_rebuild_rx_prd(dev);
+
 	for (chan = 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
 		dma_set_prd_base_addr(dev,
 				      dma_ctx->dma_config[chan].prd_tbls_dma_handle,
@@ -519,7 +574,12 @@ void thc_dma_unconfigure(struct thc_device *dev)
 {
 	int chan;
 
+	guard(mutex)(&dev->dma_ctx->prd_lock);
+
 	for (chan = 0; chan < MAX_THC_DMA_CHANNEL; chan++) {
+		if (READ_ONCE(dev->dma_ctx->dma_config[chan].state) == THC_DMA_STARTED)
+			WRITE_ONCE(dev->dma_ctx->dma_config[chan].state,
+				   THC_DMA_ENABLED);
 		dma_set_prd_base_addr(dev, 0, &dev->dma_ctx->dma_config[chan]);
 		dma_clear_prd_control(dev, &dev->dma_ctx->dma_config[chan]);
 	}
@@ -541,7 +601,16 @@ static int thc_wait_for_dma_pause(struct thc_device *dev, enum thc_dma_channel c
 			((channel == THC_RXDMA2) ? THC_M_PRT_READ_DMA_CNTRL_2_OFFSET :
 						   THC_M_PRT_READ_DMA_CNTRL_SW_OFFSET);
 
-	regmap_write_bits(dev->thc_regmap, ctrl_reg, THC_M_PRT_READ_DMA_CNTRL_START, 0);
+	{
+		guard(mutex)(&dev->dma_ctx->prd_lock);
+
+		if (READ_ONCE(dev->dma_ctx->dma_config[channel].state) ==
+		    THC_DMA_STARTED)
+			WRITE_ONCE(dev->dma_ctx->dma_config[channel].state,
+				   THC_DMA_ENABLED);
+		regmap_write_bits(dev->thc_regmap, ctrl_reg,
+				  THC_M_PRT_READ_DMA_CNTRL_START, 0);
+	}
 
 	sts_reg = (channel == THC_RXDMA1) ? THC_M_PRT_READ_DMA_INT_STS_1_OFFSET :
 			((channel == THC_RXDMA2) ? THC_M_PRT_READ_DMA_INT_STS_2_OFFSET :
@@ -695,6 +764,18 @@ static int thc_dma_read(struct thc_device *dev,
 
 	*read_len = 0;
 
+	guard(mutex)(&dev->dma_ctx->prd_lock);
+
+	/*
+	 * Nothing in the ring is ours until the engine is started: after a
+	 * reset the pointers alone say nothing about what was written.
+	 */
+	if (READ_ONCE(read_config->state) != THC_DMA_STARTED) {
+		if (read_finished)
+			*read_finished = 1;
+		return 0;
+	}
+
 	if (!is_dma_buf_empty(dev, read_config, &read_ptr, &write_ptr)) {
 		prd_table_index = write_ptr & THC_POINTER_MASK;
 
@@ -750,7 +831,7 @@ int thc_rxdma_read_safe(struct thc_device *dev, enum thc_dma_channel dma_channel
 
 	dma_config = &dev->dma_ctx->dma_config[dma_channel];
 
-	if (!dma_config->is_enabled) {
+	if (dma_config->state == THC_DMA_NONE) {
 		dev_err_once(dev->dev, "The DMA channel %d is not enabled", dma_channel);
 		return -EINVAL;
 	}
@@ -803,11 +884,16 @@ static int thc_swdma_read_start(struct thc_device *dev, void *write_buff,
 	if (ret)
 		return ret;
 
-	if (thc_wait_for_dma_pause(dev, THC_RXDMA1) || thc_wait_for_dma_pause(dev, THC_RXDMA2))
+	if (thc_wait_for_dma_pause(dev, THC_RXDMA1) ||
+	    thc_wait_for_dma_pause(dev, THC_RXDMA2) ||
+	    thc_wait_for_dma_pause(dev, THC_SWDMA))
 		return -EIO;
 
 	thc_reset_dma_settings(dev);
 
+	/* A transfer that timed out left its frame length in the entry. */
+	thc_copy_sgls_to_prd(dev, &dev->dma_ctx->dma_config[THC_SWDMA]);
+
 	/*
 	 * Max input size control feature is only available for RxDMA, it must keep disabled
 	 * during SWDMA operation, and restore to previous state after SWDMA is done.
@@ -892,6 +978,8 @@ static int thc_swdma_read_completion(struct thc_device *dev)
 
 	thc_reset_dma_settings(dev);
 
+	thc_rebuild_rx_prd(dev);
+
 	dma_set_start_bit(dev, &dev->dma_ctx->dma_config[THC_RXDMA2]);
 
 	ret = thc_interrupt_quiesce(dev, false);
@@ -921,7 +1009,7 @@ int thc_swdma_read_safe(struct thc_device *dev, void *write_buff, size_t write_l
 {
 	int ret;
 
-	if (!(&dev->dma_ctx->dma_config[THC_SWDMA])->is_enabled) {
+	if (dev->dma_ctx->dma_config[THC_SWDMA].state == THC_DMA_NONE) {
 		dev_err_once(dev->dev, "The SWDMA channel is not enabled");
 		return -EINVAL;
 	}
@@ -1072,7 +1160,7 @@ int thc_dma_write(struct thc_device *dev, void *buffer, size_t buf_len)
 	u32 sts, ctrl;
 	int ret;
 
-	if (!(&dev->dma_ctx->dma_config[THC_TXDMA])->is_enabled) {
+	if (dev->dma_ctx->dma_config[THC_TXDMA].state == THC_DMA_NONE) {
 		dev_err_once(dev->dev, "The TxDMA channel is not enabled\n");
 		return -EINVAL;
 	}
diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.h b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.h
index f6152b4209..10d83fb2a3 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.h
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-dma.h
@@ -6,6 +6,7 @@
 
 #include <linux/bits.h>
 #include <linux/dma-mapping.h>
+#include <linux/mutex.h>
 #include <linux/sizes.h>
 #include <linux/time64.h>
 #include <linux/types.h>
@@ -84,11 +85,18 @@ struct thc_prd_table {
 
 #define PRD_TABLE_SIZE	sizeof(struct thc_prd_table)
 
+enum thc_dma_state {
+	THC_DMA_NONE = 0,
+	THC_DMA_ENABLED,
+	THC_DMA_STARTED,
+};
+
 /**
  * struct thc_dma_configuration - THC DMA configure
  * @dma_channel: DMA channel for current DMA configuration
  * @prd_tbls_dma_handle: DMA buffer handle
  * @dir: Direction of DMA for this config
+ * @state: DMA channel state: none, enabled, or started
  * @prd_tbls: PRD tables for current DMA
  * @sgls: Array of pointers to scatter-gather lists
  * @sgls_nent_pages: Number of pages per scatter-gather list
@@ -104,7 +112,7 @@ struct thc_dma_configuration {
 	enum thc_dma_channel dma_channel;
 	dma_addr_t prd_tbls_dma_handle;
 	enum dma_data_direction dir;
-	bool is_enabled;
+	enum thc_dma_state state;
 
 	struct thc_prd_table *prd_tbls;
 	struct scatterlist *sgls[PRD_TABLES_NUM];
@@ -123,6 +131,8 @@ struct thc_dma_configuration {
  * struct thc_dma_context - THC DMA context
  * @thc_dma_configuration: Array of all THC Channel configures
  * @use_write_interrupts: Indicate TxDMA using interrupt or polling
+ * @prd_lock: Keeps the DMA read path off the tables while they are
+ *            rebuilt, armed, stopped or released
  * @rx_max_size_en: Temp flag to indicate THC I2C Rx max input size control feature
  *                  enabled or not, only be used during SWDMA operation.
  * @rx_int_delay_en: Temp flag to indicate THC I2C Rx interrupt delay feature
@@ -132,6 +142,9 @@ struct thc_dma_context {
 	struct thc_dma_configuration dma_config[MAX_THC_DMA_CHANNEL];
 	u8 use_write_interrupts;
 
+	/* Taken inside the bus lock, never the other way round. */
+	struct mutex prd_lock;
+
 	bool rx_max_size_en;
 	bool rx_int_delay_en;
 };
