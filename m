Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980672;
	b=LD3N1wdTugDRFSQweORxou0X3/9a9w9xrdzhOse4YTA5n/C9bld0BB8zmffsOgHp1ciJ
	 uvgIfLmj1wN6rWAtpqCB4e09WQHlteiL2Ke96+NXdgKSccqyMVPWS30nmhxL/HrD0iqLa
	 NVZ9LRJiLXuUuraQjxkfqFPtL/JSOmPnf36Nwyx+5jBIcP94DT5qkD/VNPkhj6j+QASk0
	 gme1O/EEnHu5wc6UtkZleDScSk+ylIJ6gtUMBe2hZJVGR+Lo5jKET/A8UhZRRyLqYe3Uc
	 KUW5HPwoGSMn9E6vhI+H9Eiq82YjsnR4Rr9StVEu6khCxgmiE69COQd38RuNaKfXmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980672;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=NJACslu0TP/J88lYDB1EoHHmh2kqHo1k4DhiFzhid0g=;
	b=x3dz7+jj/iFJ647xDIuiht3zpssh6qcgog6KpY0FMJr40bjp2AKH3Gciv/t9If5oNhfq
	 pfJBTezbzWfIBfCdUk0sSlXZkenUXzeSsTd6m80Wq8fSi5xETbFNZQ8pvMMA4HVKuOLhl
	 gsIKNMnD3ZVOBGaNdL4Nr86d/WLPqwhAXiOP//4usFh9LB7eo3G04T+Ox2oUewTbKqXB7
	 b5TA4G7CZs9u4m4ekHUQ4ASBx2Y4jFg5lzLz7a/mrSa48nnfBqV5TuoNlCHFKLd5GIEKM
	 6gF/J3oe4RU1Gq8wCt6C4vf1LAYS1zgY0tSghne6ArFip7NW5crkgUqtayEDbCxj2Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=pPdInEvC;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AA9606A336;
	Fri, 11 Dec 2026 09:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AA9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=pPdInEvC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=NJACslu0TP/J88lYDB1EoHHmh2kqHo1k4DhiFzhid0g=; b=pPdInEvCtvsYSeyJagXU3P7LIq
	R7tTmDc4Ax0g6HoWiqvhwwxS1KSAFFT+WUz6CQkdEhEOGSRBqYZKpsFQFLzxeSE2n1rX7tq5Vq3bz
	6eh9hmr3p4irZuUiyZ3jvLTqGT0wok4zN2IP6SFm9izawCm5WZPWmZeQb3IZ+PJe1DxhUWU/4yv+/
	nCUj4HxhAcsitgOq9c/yIOlYwnSNzWN96bcsWKrx0prsPEq6Sdmlo+TF0HMPev9Jc4PRjgyYA5C+J
	M5OLIh5BQGCufYFTgaLB3A7NzbXzaDK1RNiuo7las+zcctsc4sWc+UeZk+TDNd4JT7QfRfVAmmQeP
	j1oCYjRQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbwl8-001DAy-0m;
	Fri, 11 Dec 2026 09:17:47 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH v12 3/6] HID: intel-thc-hid: intel-ipts: Receive reports
Date: Fri, 11 Dec 2026 17:17:09 +0800
Message-ID: <20261211091726.724817-3-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796968819.git.emfox@debian.org>
References: <cover.1796968819.git.emfox@debian.org>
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

Start the DMA engines and the port interrupt, carry frames in both
directions (input reports, descriptor and feature answers) and recover from
a transfer error in a work item. The buffers are sized from the
configuration block and allocated once, then reused across starts.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../intel-thc-hid/intel-ipts/ipts-protocol.c  | 211 +++++++++-
 .../intel-thc-hid/intel-ipts/ipts-protocol.h  |  21 +
 drivers/hid/intel-thc-hid/intel-ipts/ipts.h   |  59 +++
 .../hid/intel-thc-hid/intel-ipts/pci-ipts.c   | 392 +++++++++++++++++-
 4 files changed, 678 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
index 59e9ea4ed..2ee43c630 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.c
@@ -3,8 +3,13 @@
  * Transport for THC ports in IPTS mode: plain SPI with a private framing.
  */
 
+#include <linux/cleanup.h>
 #include <linux/delay.h>
+#include <linux/hid.h>
+#include <linux/math.h>
+#include <linux/minmax.h>
 #include <linux/string.h>
+#include <linux/unaligned.h>
 
 #include "intel-thc-dev.h"
 #include "intel-thc-hw.h"
@@ -82,6 +87,162 @@ static int thc_ipts_touch_set(struct thc_ipts *idev, bool enable)
 				 &touch);
 }
 
+/**
+ * thc_ipts_send - Send one frame to the controller
+ * @idev: port to send on
+ * @code: frame code, see the THC_IPTS_TX_* defines
+ * @data: payload, which goes out padded to a four byte boundary
+ * @len: payload length in bytes
+ * @seq: set to the reset counter the frame was sent under, may be %NULL
+ *
+ * Build the frame in @idev->tx_frame and hand it to the transmit engine.
+ * The lock is taken here rather than by the callers: none of them may hold
+ * it across the wait for the completion.
+ *
+ * Context: Can sleep.
+ * Return: 0 on success, -EAGAIN while a reset is queued, -ENODEV when the
+ * engines are not up, -ESHUTDOWN while the port stops, or another negative
+ * error code on failure.
+ */
+int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
+		  size_t len, unsigned int *seq)
+{
+	size_t padded = round_up(len, 4);
+	u8 *frame = idev->tx_frame;
+	int ret;
+
+	/*
+	 * A request from the handler thread would wait for a completion only that
+	 * thread delivers: refuse it.
+	 */
+	if (current == READ_ONCE(idev->irq_thread))
+		return -EBUSY;
+
+	guard(mutex)(&idev->tx_lock);
+
+	if (READ_ONCE(idev->stopping))
+		return -ESHUTDOWN;
+	/* A reset is queued or running: the write would only time out. */
+	if (READ_ONCE(idev->recover_pending) || READ_ONCE(idev->recovering))
+		return -EAGAIN;
+	/* No engine to write into: waiting for a reset would not help. */
+	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
+		return -ENODEV;
+	if (THC_IPTS_TX_HDR_SIZE + padded > idev->max_tx)
+		return -EMSGSIZE;
+
+	put_unaligned_le32(code, frame);
+	put_unaligned_le32((u32)len, frame + 4);
+	memset(frame + THC_IPTS_TX_HDR_SIZE, 0, padded);
+	if (len && data)
+		memcpy(frame + THC_IPTS_TX_HDR_SIZE, data, len);
+
+	/*
+	 * The handler thread delivers the completion of this write, so mark the
+	 * wait: a reset that is queued while it runs has to leave the line open
+	 * until the completion has arrived.
+	 */
+	WRITE_ONCE(idev->tx_in_flight, true);
+	ret = thc_dma_write(idev->thc, frame, THC_IPTS_TX_HDR_SIZE + padded);
+	WRITE_ONCE(idev->tx_in_flight, false);
+	/*
+	 * Counted under the lock, so a reset that takes it afterwards drops this
+	 * frame.
+	 */
+	if (!ret && seq)
+		*seq = READ_ONCE(idev->recover_seq);
+
+	return ret;
+}
+
+static void thc_ipts_descriptor(struct thc_ipts *idev, const u8 *data,
+				size_t len)
+{
+	/* One answer per request: a late reply must not overwrite it. */
+	if (len <= THC_IPTS_DESC_PREAMBLE || READ_ONCE(idev->have_desc))
+		return;
+
+	len = min(len - THC_IPTS_DESC_PREAMBLE, idev->max_rx);
+	memcpy(idev->desc, data + THC_IPTS_DESC_PREAMBLE, len);
+	idev->desc_len = len;
+	/* The bytes and the length have to land before the flag is seen. */
+	smp_store_release(&idev->have_desc, true);
+	wake_up(&idev->wq);
+}
+
+static void thc_ipts_feature(struct thc_ipts *idev, const u8 *data,
+			     size_t len)
+{
+	if (!len)
+		return;
+
+	/* Only a frame that arrives while a request is waiting is taken. */
+	mutex_lock(&idev->feature_lock);
+	if (!idev->feature_pending ||
+	    (idev->feature_id && data[0] != idev->feature_id)) {
+		mutex_unlock(&idev->feature_lock);
+		return;
+	}
+
+	len = min(len, idev->max_rx);
+	memcpy(idev->feature, data, len);
+	idev->feature_len = len;
+	WRITE_ONCE(idev->feature_done, true);
+	mutex_unlock(&idev->feature_lock);
+
+	wake_up(&idev->wq);
+}
+
+/**
+ * thc_ipts_handle_frame - Dispatch one received frame
+ * @idev: port the frame arrived on
+ * @len: bytes the engine delivered, header included
+ *
+ * The header carries the code and the payload length; the payload is handed
+ * to the HID device or kept for a descriptor or feature handshake. A frame
+ * shorter than the header, or one whose length runs past the buffer, is
+ * dropped.
+ *
+ * Context: Can sleep.
+ */
+void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len)
+{
+	const u8 *payload = idev->rx_frame + THC_IPTS_RX_HDR_SIZE;
+	size_t capacity = idev->max_rx - THC_IPTS_RX_HDR_SIZE;
+	u32 code, size;
+
+	if (len < THC_IPTS_RX_HDR_SIZE)
+		return;
+
+	code = get_unaligned_le32(idev->rx_frame);
+	/* The header may claim more than what actually arrived. */
+	size = min_t(u32, get_unaligned_le32(idev->rx_frame + 4), capacity);
+	size = min_t(u32, size, len - THC_IPTS_RX_HDR_SIZE);
+
+	switch (code) {
+	case THC_IPTS_RX_INPUT: {
+		struct hid_device *hdev = READ_ONCE(idev->hid);
+
+		if (hdev)
+			hid_safe_input_report(hdev, HID_INPUT_REPORT,
+					      (u8 *)payload, capacity, size, 1);
+		break;
+	}
+	case THC_IPTS_RX_DESC:
+		thc_ipts_descriptor(idev, payload, size);
+		break;
+	case THC_IPTS_RX_FEATURE:
+		thc_ipts_feature(idev, payload, size);
+		break;
+	case THC_IPTS_RX_RESET:
+		dev_warn(idev->dev, "controller asked for a reset\n");
+		break;
+	default:
+		dev_dbg(idev->dev, "frame code %u, %u bytes\n", code, size);
+		break;
+	}
+}
+
 /**
  * thc_ipts_start - Bring one port up
  * @idev: port to start
@@ -100,6 +261,11 @@ int thc_ipts_start(struct thc_ipts *idev)
 	bool supported;
 	int ret;
 
+	WRITE_ONCE(idev->stopping, false);
+	WRITE_ONCE(idev->recover_pending, false);
+	WRITE_ONCE(idev->recovering, false);
+	WRITE_ONCE(idev->feature_off, false);
+
 	ret = thc_interrupt_quiesce(idev->thc, true);
 	if (ret)
 		return ret;
@@ -201,6 +367,16 @@ int thc_ipts_start(struct thc_ipts *idev)
 		return ret;
 	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
 
+	/* Sets the type field to invalid; RXDMA2 start writes the real one. */
+	thc_interrupt_config(idev->thc);
+
+	ret = thc_ipts_dma_start(idev);
+	if (ret)
+		return ret;
+	WRITE_ONCE(idev->state, THC_IPTS_DMA);
+
+	thc_interrupt_enable(idev->thc, true);
+
 	return 0;
 }
 
@@ -216,11 +392,40 @@ int thc_ipts_start(struct thc_ipts *idev)
  */
 void thc_ipts_stop(struct thc_ipts *idev)
 {
+	/*
+	 * Refuse requests, then wait for one inside thc_dma_write(): its
+	 * completion comes through this handler.
+	 */
+	WRITE_ONCE(idev->stopping, true);
+	wake_up(&idev->wq);
+	mutex_lock(&idev->tx_lock);
+	mutex_unlock(&idev->tx_lock);
+
+	thc_interrupt_enable(idev->thc, false);
+	synchronize_irq(idev->irq);
+	cancel_work_sync(&idev->recover_work);
+
+	/* A run that was already in flight may have unmasked on its way out. */
+	thc_interrupt_enable(idev->thc, false);
+
+	/* Stop the controller and keep it in reset until the next start. */
 	if (READ_ONCE(idev->state) >= THC_IPTS_CONFIG)
 		thc_ipts_touch_set(idev, false);
 
-	/* Keep the touch IC in reset until the next start. */
-	thc_tic_reset(idev->thc, true);
-	thc_interrupt_quiesce(idev->thc, true);
+	if (READ_ONCE(idev->state) >= THC_IPTS_RESET)
+		thc_tic_reset(idev->thc, true);
+
+	/*
+	 * The tables are not devm-managed; release them even if the engine did
+	 * not stop.  A port that never reached CONFIG was never unquiesced.
+	 */
+	if (READ_ONCE(idev->state) >= THC_IPTS_CONFIG &&
+	    thc_interrupt_quiesce(idev->thc, true))
+		dev_warn(idev->dev, "engine did not stop, releasing anyway\n");
+	thc_ipts_dma_stop(idev);
 	WRITE_ONCE(idev->state, THC_IPTS_DOWN);
+
+	/* Wait for a handler that may still look at the ring. */
+	synchronize_irq(idev->irq);
+	thc_interrupt_enable(idev->thc, false);
 }
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
index aff52c0e9..def108d3a 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts-protocol.h
@@ -19,6 +19,13 @@
 #define THC_IPTS_CFG_TRIES		10
 #define THC_IPTS_CFG_RETRY_MS		100
 
+/* A report descriptor arrives with eight bytes of preamble in front of it. */
+#define THC_IPTS_DESC_PREAMBLE	8
+
+/* Retry budget for the report descriptor handshake. */
+#define THC_IPTS_REQ_TRIES		6
+#define THC_IPTS_REQ_TIMEOUT_MS	300
+
 #define THC_IPTS_CFG_KNOWN		40
 
 /* The block as far as this driver reads it, padded to its full size. */
@@ -73,6 +80,17 @@ static_assert(offsetof(struct thc_ipts_cfg, device_id) == 0x14);
 #define THC_IPTS_RX_HDR_SIZE		64
 #define THC_IPTS_TX_HDR_SIZE		8
 
+/* Frame codes. The same numbers mean different things per direction. */
+#define THC_IPTS_RX_INPUT		3
+#define THC_IPTS_RX_FEATURE		4
+#define THC_IPTS_RX_DESC		5
+#define THC_IPTS_RX_RESET		7
+
+#define THC_IPTS_TX_SET_FEATURE	3
+#define THC_IPTS_TX_GET_FEATURE	4
+#define THC_IPTS_TX_OUTPUT		5
+#define THC_IPTS_TX_GET_DESC		7
+
 /**
  * enum thc_ipts_state - how far the port has been brought up
  * @THC_IPTS_DOWN: no controller, nothing set up on the port
@@ -95,6 +113,9 @@ enum thc_ipts_state {
 
 struct thc_ipts;
 
+int thc_ipts_send(struct thc_ipts *idev, u32 code, const void *data,
+		  size_t len, unsigned int *seq);
+void thc_ipts_handle_frame(struct thc_ipts *idev, size_t len);
 int thc_ipts_start(struct thc_ipts *idev);
 void thc_ipts_stop(struct thc_ipts *idev);
 
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
index ed41f3ecb..285d56219 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
+++ b/drivers/hid/intel-thc-hid/intel-ipts/ipts.h
@@ -3,7 +3,12 @@
 #define _IPTS_H_
 
 #include <linux/device.h>
+#include <linux/hid.h>
+#include <linux/mutex.h>
+#include <linux/sched.h>
 #include <linux/types.h>
+#include <linux/wait.h>
+#include <linux/workqueue.h>
 
 #include "ipts-protocol.h"
 
@@ -28,22 +33,76 @@ struct thc_device;
  * struct thc_ipts - state of one THC port in IPTS mode
  * @dev: device used for resources and logging
  * @thc: shared THC core context
+ * @irq: interrupt line of the port
  * @cfg: configuration block last read from the controller
  * @vendor: vendor ID the controller reports for its HID device
  * @product: product ID the controller reports for its HID device
  * @max_rx: largest frame the controller may send, in bytes
  * @max_tx: largest frame the driver may send, in bytes
+ * @buf_rx: allocated size of @rx_frame
+ * @buf_tx: allocated size of @tx_frame
+ * @rx_frame: buffer for one received frame, including its header
+ * @tx_frame: buffer for one frame to send, including its header
+ * @desc: copy of the report descriptor, past its preamble
+ * @desc_len: length of @desc
+ * @have_desc: a descriptor arrived and has not been consumed yet
+ * @feature: buffer a feature report is collected in
+ * @feature_len: length of the report in @feature
+ * @feature_id: report ID that was asked for, checked against the answer
+ * @feature_pending: a feature report was asked for and has not arrived yet
+ * @feature_done: a feature report arrived and has not been consumed yet
+ * @feature_off: a request timed out and no more are taken until the port
+ *	restarts
+ * @feature_lock: protects the feature report buffer and its flags
+ * @wq: waited on for a report descriptor or a feature report
+ * @tx_lock: serialises writes into @tx_frame
+ * @tx_in_flight: a write waits for a completion this handler delivers
+ * @hid: HID device the reports are handed to, once it has been registered
+ * @recover_work: resets the receive engine after a transfer error
  * @state: how far the port has been brought up, see enum thc_ipts_state
+ * @recover_pending: a reset is wanted, refuse new requests
+ * @recovering: a reset is queued or running, ignore the interrupt
+ * @recover_seq: number of resets that ran, to tell a dropped answer apart
+ * @stopping: the port is being torn down, ignore the interrupt
+ * @irq_thread: thread the port interrupt is handled in, once it has run
  */
 struct thc_ipts {
 	struct device		*dev;
 	struct thc_device	*thc;
+	int			irq;
 	struct thc_ipts_cfg	cfg;
 	u16			vendor;
 	u16			product;
 	size_t			max_rx;
 	size_t			max_tx;
+	size_t			buf_rx;
+	size_t			buf_tx;
+	u8			*rx_frame;
+	u8			*tx_frame;
+	u8			*desc;
+	size_t			desc_len;
+	bool			have_desc;
+	u8			*feature;
+	size_t			feature_len;
+	u8			feature_id;
+	bool			feature_pending;
+	bool			feature_done;
+	bool			feature_off;
+	struct mutex		feature_lock;	/* feature report handshake */
+	wait_queue_head_t	wq;
+	struct mutex		tx_lock;	/* transmit frame */
+	bool			tx_in_flight;	/* completion awaited */
+	struct hid_device	*hid;
+	struct work_struct	recover_work;
 	enum thc_ipts_state	state;
+	bool			recover_pending;
+	bool			recovering;
+	unsigned int		recover_seq;
+	bool			stopping;
+	struct task_struct	*irq_thread;
 };
 
+int thc_ipts_dma_start(struct thc_ipts *idev);
+void thc_ipts_dma_stop(struct thc_ipts *idev);
+
 #endif /* _IPTS_H_ */
diff --git a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
index 481a6a082..c45189636 100644
--- a/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
+++ b/drivers/hid/intel-thc-hid/intel-ipts/pci-ipts.c
@@ -1,16 +1,30 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
- * PCI glue for the Intel Touch Host Controller in IPTS mode. Ports that
- * the HIDSPI driver already claims are deliberately left out of the ID table.
+ * PCI glue for the Intel Touch Host Controller in IPTS mode: the DMA
+ * engines, the port interrupt and the frame buffers. Ports that the HIDSPI
+ * driver already claims are deliberately left out of the ID table.
  */
 
 #include <linux/dma-mapping.h>
+#include <linux/interrupt.h>
+#include <linux/math.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/sizes.h>
+#include <linux/workqueue.h>
 
 #include "intel-thc-dev.h"
 #include "ipts.h"
 
+/* One page per PRD entry; a larger frame cannot be received. */
+#define THC_IPTS_RX_MAX			(PRD_ENTRIES_NUM * SZ_4K)
+
+/*
+ * The core reports one cause per pass: allow a pass per cause and one to
+ * confirm the status is drained.
+ */
+#define THC_IPTS_IRQ_PASSES		(THC_UNKNOWN_INT + 1)
+
 static const struct pci_device_id thc_ipts_pci_ids[] = {
 	/* Lakefield */
 	{PCI_DEVICE_DATA(INTEL, THC_LKF_PORT1, NULL)},
@@ -34,9 +48,333 @@ static const struct pci_device_id thc_ipts_pci_ids[] = {
 };
 MODULE_DEVICE_TABLE(pci, thc_ipts_pci_ids);
 
+static void thc_ipts_buf_free(struct thc_ipts *idev)
+{
+	kfree(idev->feature);
+	idev->feature = NULL;
+	kfree(idev->desc);
+	idev->desc = NULL;
+	kfree(idev->tx_frame);
+	idev->tx_frame = NULL;
+	kfree(idev->rx_frame);
+	idev->rx_frame = NULL;
+}
+
+/*
+ * The sizes come from the configuration block, so the buffers are allocated
+ * once, on the first start, and released when the driver goes away. A start
+ * after a resume finds them in place.
+ */
+static int thc_ipts_buf_alloc(struct thc_ipts *idev)
+{
+	size_t rx = round_up(idev->max_rx, SZ_4K);
+
+	if (idev->rx_frame) {
+		if (rx <= idev->buf_rx && idev->max_tx <= idev->buf_tx)
+			return 0;
+
+		/*
+		 * Not expected across a resume, but a larger frame must not be
+		 * dropped into a smaller buffer: the port is quiesced here, so
+		 * the buffers can be replaced.
+		 */
+		dev_warn(idev->dev,
+			 "controller reports larger buffers, reallocating\n");
+		thc_ipts_buf_free(idev);
+	}
+
+	idev->rx_frame = kmalloc(rx, GFP_KERNEL);
+	idev->tx_frame = kmalloc(idev->max_tx, GFP_KERNEL);
+	idev->desc = kmalloc(idev->max_rx, GFP_KERNEL);
+	idev->feature = kmalloc(idev->max_rx, GFP_KERNEL);
+	if (!idev->rx_frame || !idev->tx_frame || !idev->desc ||
+	    !idev->feature) {
+		thc_ipts_buf_free(idev);
+		return -ENOMEM;
+	}
+
+	idev->buf_rx = rx;
+	idev->buf_tx = idev->max_tx;
+
+	return 0;
+}
+
+/**
+ * thc_ipts_dma_start - Configure the DMA engines of the port
+ * @idev: port to start the engines for
+ *
+ * Size the frame buffers from the configuration block, point the receive and
+ * transmit engines at them and arm the engines. Only RXDMA2 and TXDMA are
+ * used.
+ *
+ * Context: Can sleep.
+ * Return: 0 on success or a negative error code on failure.
+ */
+int thc_ipts_dma_start(struct thc_ipts *idev)
+{
+	int ret;
+
+	/*
+	 * The core refuses frames larger than the receive ring: fail here
+	 * instead of in sgl_alloc().
+	 */
+	if (idev->max_rx > THC_IPTS_RX_MAX) {
+		dev_err(idev->dev, "receive buffer of %zu bytes is too large\n",
+			idev->max_rx);
+		return -ENODEV;
+	}
+
+	ret = thc_ipts_buf_alloc(idev);
+	if (ret)
+		return ret;
+
+	ret = thc_dma_set_max_packet_sizes(idev->thc, 0, idev->max_rx,
+					   idev->max_tx, 0);
+	if (ret)
+		return ret;
+
+	ret = thc_dma_allocate(idev->thc);
+	if (ret)
+		return ret;
+
+	ret = thc_dma_configure(idev->thc);
+	if (ret) {
+		thc_dma_release(idev->thc);
+		return ret;
+	}
+
+	return 0;
+}
+
+/**
+ * thc_ipts_dma_stop - Stop the DMA engines and release their tables
+ * @idev: port to stop the engines for
+ *
+ * The tables are not devm-managed, so they are released even when the
+ * engines did not stop. The frame buffers stay for the next start.
+ *
+ * Context: Can sleep.
+ */
+void thc_ipts_dma_stop(struct thc_ipts *idev)
+{
+	/*
+	 * A failed reset leaves the state below DMA with the tables still
+	 * allocated.
+	 */
+	if (READ_ONCE(idev->state) >= THC_IPTS_CONFIG)
+		thc_dma_unconfigure(idev->thc);
+
+	WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
+	thc_dma_release(idev->thc);
+}
+
+static int thc_ipts_read_frames(struct thc_ipts *idev)
+{
+	for (;;) {
+		size_t len = 0;
+		int finished = 0;
+
+		if (thc_rxdma_read(idev->thc, THC_RXDMA2, idev->rx_frame,
+				   &len, &finished)) {
+			dev_warn_once(idev->dev,
+				      "cannot read a frame from the engine\n");
+			return -EIO;
+		}
+
+		if (!len)
+			break;
+
+		thc_ipts_handle_frame(idev, len);
+		if (finished)
+			break;
+	}
+
+	return 0;
+}
+
+static irqreturn_t thc_ipts_hardirq(int irq, void *data)
+{
+	struct thc_ipts *idev = data;
+
+	/* Nothing of ours is pending: the cause belongs to a sharer. */
+	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
+		return IRQ_NONE;
+
+	/* Level triggered and shared: mask first, or it stays asserted. */
+	thc_interrupt_enable(idev->thc, false);
+
+	/*
+	 * A reset in flight owns the status registers and acknowledges nothing,
+	 * but the level it is about to clear is ours and stays asserted until
+	 * the reset has run: claim it here, masked, instead of feeding an
+	 * unhandled level to the spurious detector.
+	 */
+	if (READ_ONCE(idev->recovering))
+		return IRQ_HANDLED;
+
+	/*
+	 * A teardown still needs this thread: it delivers the completion a
+	 * pending write holds the bus lock for.
+	 */
+	return IRQ_WAKE_THREAD;
+}
+
+/*
+ * Refuse new requests; the work item masks the port once a pending write is
+ * done.
+ */
+static void thc_ipts_request_recover(struct thc_ipts *idev)
+{
+	if (READ_ONCE(idev->recover_pending))
+		return;
+
+	WRITE_ONCE(idev->recover_pending, true);
+	schedule_work(&idev->recover_work);
+	/* A request waiting for the port looks at that flag. */
+	wake_up(&idev->wq);
+}
+
+/*
+ * The reset waits for the bus lock a pending write holds.
+ */
+static void thc_ipts_recover(struct work_struct *work)
+{
+	struct thc_ipts *idev = container_of(work, struct thc_ipts,
+					     recover_work);
+
+	/* A teardown owns the engine now. */
+	if (READ_ONCE(idev->stopping)) {
+		WRITE_ONCE(idev->recover_pending, false);
+		wake_up(&idev->wq);
+		return;
+	}
+
+	/*
+	 * A write on the wire needs the interrupt this reset is about to mask:
+	 * let it finish first.
+	 */
+	mutex_lock(&idev->tx_lock);
+	WRITE_ONCE(idev->recovering, true);
+	mutex_unlock(&idev->tx_lock);
+
+	/*
+	 * Mask, then wait out a run already inside: the status registers
+	 * belong to the reset.
+	 */
+	thc_interrupt_enable(idev->thc, false);
+	synchronize_irq(idev->irq);
+	/* A run may have unmasked on its way out: mask again. */
+	thc_interrupt_enable(idev->thc, false);
+
+	if (thc_rxdma_reset(idev->thc)) {
+		/* Nothing left to reset: stay masked and fail with -ENODEV. */
+		dev_err(idev->dev, "cannot reset the receive engine\n");
+		WRITE_ONCE(idev->state, THC_IPTS_CONFIG);
+		WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
+		WRITE_ONCE(idev->recover_pending, false);
+		WRITE_ONCE(idev->recovering, false);
+		wake_up(&idev->wq);
+		return;
+	}
+
+	/* Clear the queued flag before the running one. */
+	WRITE_ONCE(idev->recover_seq, READ_ONCE(idev->recover_seq) + 1);
+	WRITE_ONCE(idev->recover_pending, false);
+	WRITE_ONCE(idev->recovering, false);
+
+	/* A request waiting out the reset is looking at that flag. */
+	wake_up(&idev->wq);
+
+	if (!READ_ONCE(idev->stopping))
+		thc_interrupt_enable(idev->thc, true);
+}
+
+static irqreturn_t thc_ipts_thread(int irq, void *data)
+{
+	struct thc_ipts *idev = data;
+	irqreturn_t ret = IRQ_NONE;
+	bool need_recover = false;
+	bool reported = false;
+	int pass;
+
+	/*
+	 * Remember this thread: a request from it would wait for a completion
+	 * only it delivers.
+	 */
+	WRITE_ONCE(idev->irq_thread, current);
+
+	/* A sharer can queue a second run: mask again. */
+	thc_interrupt_enable(idev->thc, false);
+
+	/* The port stays masked while reading: causes only leave status bits. */
+	for (pass = 0; pass < THC_IPTS_IRQ_PASSES; pass++) {
+		int mask;
+
+		/* A reset owns the status registers: acknowledge nothing here. */
+		if (READ_ONCE(idev->recovering))
+			break;
+
+		mask = thc_interrupt_handler(idev->thc);
+
+		if (mask == BIT(THC_UNKNOWN_INT))
+			break;
+
+		ret = IRQ_HANDLED;
+		if (mask & (BIT(THC_FATAL_ERR_INT) | BIT(THC_TXN_ERR_INT))) {
+			/* An overrun repeats until the reset: report the first. */
+			if (!reported && !READ_ONCE(idev->recover_pending)) {
+				dev_err(idev->dev,
+					"transfer error, resetting the engine\n");
+				reported = true;
+			}
+			/* The teardown has its own reset to wait for. */
+			if (!READ_ONCE(idev->stopping))
+				need_recover = true;
+			/*
+			 * The core stops at the first cause; a completion behind
+			 * it would time out.
+			 */
+			continue;
+		}
+
+		/* A reset is queued or running: read the status, not the ring. */
+		if (need_recover || READ_ONCE(idev->recover_pending) ||
+		    READ_ONCE(idev->recovering) ||
+		    READ_ONCE(idev->stopping))
+			continue;
+
+		if (mask & BIT(THC_RXDMA2_INT) && thc_ipts_read_frames(idev))
+			need_recover = true;
+	}
+
+	/* Only queue the reset: a frame read now would corrupt the ring. */
+	if (need_recover)
+		thc_ipts_request_recover(idev);
+
+	/* A port below its engines has nothing to serve on the line. */
+	if (READ_ONCE(idev->state) < THC_IPTS_DMA)
+		return ret;
+
+	/*
+	 * An overrun is a level that stays asserted until the reset has run, so
+	 * a queued reset and a teardown keep the line masked here: opening it
+	 * again would only repeat this run and keep the work item from running.
+	 * A write is the exception: its completion only arrives through this
+	 * thread, so masking here would leave it to time out.
+	 */
+	if (!READ_ONCE(idev->recovering) &&
+	    (READ_ONCE(idev->tx_in_flight) ||
+	     (!READ_ONCE(idev->recover_pending) &&
+	      !READ_ONCE(idev->stopping))))
+		thc_interrupt_enable(idev->thc, true);
+
+	return ret;
+}
+
 static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_id *id)
 {
 	struct thc_ipts *idev;
+	unsigned long flags;
 	void __iomem *mem;
 	int ret;
 
@@ -45,7 +383,11 @@ static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_id *id)
 		return -ENOMEM;
 
 	idev->dev = &pci->dev;
+	mutex_init(&idev->tx_lock);
+	mutex_init(&idev->feature_lock);
+	init_waitqueue_head(&idev->wq);
 	pci_set_drvdata(pci, idev);
+	INIT_WORK(&idev->recover_work, thc_ipts_recover);
 
 	ret = pcim_enable_device(pci);
 	if (ret) {
@@ -77,9 +419,51 @@ static int thc_ipts_probe(struct pci_dev *pci, const struct pci_device_id *id)
 	if (IS_ERR(idev->thc))
 		return PTR_ERR(idev->thc);
 
+	/*
+	 * Firmware may leave the global enable set: mask until a handler is in
+	 * place.
+	 */
+	thc_interrupt_enable(idev->thc, false);
+
+	/*
+	 * Remapping rejects MSI here, so take the legacy pin; MSI only if no
+	 * pin.
+	 */
+	flags = IRQF_SHARED | IRQF_COND_ONESHOT;
+	ret = pci_alloc_irq_vectors(pci, 1, 1, PCI_IRQ_INTX);
+	if (ret < 0) {
+		dev_warn(idev->dev, "no interrupt pin, falling back to MSI\n");
+		ret = pci_alloc_irq_vectors(pci, 1, 1,
+					    PCI_IRQ_MSI | PCI_IRQ_MSIX);
+		/* A message interrupt is neither shared nor oneshot. */
+		flags = 0;
+	}
+	if (ret < 0) {
+		dev_err(idev->dev, "no interrupt vector, error %d\n", ret);
+		return ret;
+	}
+
+	idev->irq = pci_irq_vector(pci, 0);
+	if (idev->irq < 0) {
+		dev_err(idev->dev, "no interrupt number, error %d\n",
+			idev->irq);
+		return idev->irq;
+	}
+
+	/* Oneshot only if a sharer has it: the hardirq masks the port. */
+	ret = devm_request_threaded_irq(idev->dev, idev->irq, thc_ipts_hardirq,
+					thc_ipts_thread, flags, KBUILD_MODNAME,
+					idev);
+	if (ret) {
+		dev_err(idev->dev, "cannot get the interrupt, error %d\n", ret);
+		return ret;
+	}
+
 	ret = thc_ipts_start(idev);
 	if (ret) {
 		thc_ipts_stop(idev);
+		thc_ipts_buf_free(idev);
+		devm_free_irq(idev->dev, idev->irq, idev);
 		return ret;
 	}
 
@@ -96,6 +480,10 @@ static void thc_ipts_remove(struct pci_dev *pci)
 	struct thc_ipts *idev = pci_get_drvdata(pci);
 
 	thc_ipts_stop(idev);
+	thc_ipts_buf_free(idev);
+
+	/* Free the handler before the vector goes. */
+	devm_free_irq(idev->dev, idev->irq, idev);
 	pci_clear_master(pci);
 }
 
