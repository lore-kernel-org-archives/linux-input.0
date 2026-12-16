Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440174;
	b=OMcUFAXOprId7LMwA6CsTmNyd7ZWupxgCUPlnc4vC6raMM9IvNNbn0BYxW9fVi+27a0s
	 K5JPbf75BXXAvsEO/iBiTgY7+DiMsBrGpH07grsiRXz+q//sSqcEUsy+q+K03Dl/r0Ewj
	 mMNBOrrcJPlIl97rv+K87pn+vCToDrXdJLBV8J+fT7eccm/26Ve2A7c1d/CD8W1TV6wHh
	 CYMyvOSZ4+liTjWvoxIe/d0hC47j6MMwvdjU3Xg0D7x3saJRZ3+VwxJCN2uWAiFbGwjZD
	 jpNrNbvDDguK4WselSqhs0/DK52FucI+e8QsfDrkwAsj0xZe3zgd3DnjnTwwIrZlSsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=Rj/RZy2EuHmUtPS9ZM+rjSWa0nsJfPP7VezbyJuwPgo=;
	b=bG8yWieFBxdzP3sWD+i09PZeIdaImhf/aPppBEWvvlAVEgJ/ndd2GHXPHwR+SAl+FfPQ
	 KOqgO+iikbfND/RCLm7rQJ5yfyDeHMwASjupgZ5CKZUB3pVv/ZzIt/QE17bOOYqFLVViD
	 QunECBzUpV8f24MpYE95v9qeLG1q4lrPtxYElL9b+mZVSg9mxO63+cqwQdoYY5BoUZgUc
	 TUVa1kpYIoLXT3LZc2fx+UdY4lvqKXz73Z12ICSE4gzuIoKkvaf5iwGD8UFmq/TIWlKmd
	 oOp05cqYV+LXP5myW3H/mWIiQAOo7eoW+VKkGObJ+wJR97AS1veRx0Lqvx7o45gvwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c699Tw8u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F134B606A68C;
	Wed, 16 Dec 2026 16:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c699Tw8u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D23BD1F01565;
	Wed, 16 Dec 2026 16:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440173;
	bh=Rj/RZy2EuHmUtPS9ZM+rjSWa0nsJfPP7VezbyJuwPgo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c699Tw8uQ/+ysptYjUxVoDVQLBqlOW80x2ShitfxcMtSmC2jWhUaXE9mLyttJcOzG
	 NzAig/mN/ZsCmJRT1jVTmyPgJSXMLXVEb7wnTK7uV2nCMkqIYUVev00KBdnJQbtS/E
	 gOFF+s4WYe9FhVDBtD4Bhy/L86PnzrPC9XrCgx+HCnqiwZvZ2NBYv+9972DHnGqurG
	 jMaziR4TgwszkEU6Z7Gw/eYYBHS9drT957FJTYdHGrR+VQ1idTk3N5LZiChPrW/vQW
	 +VNwaeg8IlwqSbpDVkQulgvL2K9M9apEuDxRbdwdPw9YdUO3rK5INXGB5+bmwhpLpa
	 wHGYij2wgainA==
From: Leon Romanovsky <leon@kernel.org>
To: Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	Mans Rullgard <mans@mansr.com>,
	Dan Williams <djbw@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Lukas Wunner <lukas@wunner.de>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@osdl.org>,
	Jeff Garzik <jeff@garzik.org>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-input@vger.kernel.org
Subject: [PATCH v2 02/19] Bluetooth: btusb: Fix MediaTek ISO claim locking
Date: Wed, 16 Dec 2026 18:55:22 +0200
Message-ID: <20261216-usb-fixes-v2-2-a9e33604eecc@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

MediaTek ISO claims are performed from HCI setup work outside USB probe.
Locking only the interface does not protect the claim against teardown
of the parent device. Unconditionally waiting for the parent lock can
deadlock with disconnect while it drains the setup work.

Resume the interface before acquiring the parent lock and use bounded
retries to keep the interface locked while claiming it. Propagate resume
and lock failures to setup, since controller setup requires the parent
device. Keep a failed claim non-fatal: MT7663 and MT7668 leave interface
2 to Wi-Fi.

Fixes: ceac1cb0259d ("Bluetooth: btusb: mediatek: add ISO data transmission functions")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/bluetooth/btusb_main.c | 53 +++++++++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 16 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 95398e2ca098..935db139176b 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2995,40 +2995,54 @@ static int btusb_recv_event_realtek(struct hci_dev *hdev, struct sk_buff *skb)
 	return hci_recv_frame(hdev, skb);
 }
 
-static void btusb_mtk_claim_iso_intf(struct btusb_data *data)
+#define BTUSB_MTK_ISO_LOCK_TRIES	5
+static int btusb_mtk_claim_iso_intf(struct btusb_data *data)
 {
 	struct btmtk_data *btmtk_data;
-	int err;
+	int err, i;
 
 	if (!data->hdev)
-		return;
+		return 0;
 
 	btmtk_data = hci_get_priv(data->hdev);
 	if (!btmtk_data)
-		return;
+		return 0;
 
 	if (!btmtk_data->isopkt_intf) {
 		bt_dev_err(data->hdev, "Can't claim NULL iso interface");
-		return;
+		return 0;
 	}
 
-	/*
-	 * The function usb_driver_claim_interface() is documented to need
-	 * locks held if it's not called from a probe routine. The code here
-	 * is called from the hci_power_on workqueue, so grab the lock.
-	 */
+	err = usb_autopm_get_interface(data->intf);
+	if (err)
+		return err;
+
+	/* Disconnect may hold the parent lock while waiting for this work. */
+	for (i = 0; i < BTUSB_MTK_ISO_LOCK_TRIES; i++) {
+		err = usb_lock_device_for_reset(data->udev, data->intf);
+		if (err != -EBUSY)
+			break;
+	}
+	if (err)
+		goto put_interface;
+
 	device_lock(&btmtk_data->isopkt_intf->dev);
 	err = usb_driver_claim_interface(&btusb_driver,
 					 btmtk_data->isopkt_intf, data);
 	device_unlock(&btmtk_data->isopkt_intf->dev);
-	if (err < 0) {
-		btmtk_data->isopkt_intf = NULL;
+	if (err) {
+		/* MT7663 and MT7668 leave interface 2 to Wi-Fi. */
 		bt_dev_err(data->hdev, "Failed to claim iso interface: %d", err);
-		return;
+		err = 0;
+	} else {
+		init_usb_anchor(&btmtk_data->isopkt_anchor);
+		set_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags);
 	}
 
-	set_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags);
-	init_usb_anchor(&btmtk_data->isopkt_anchor);
+	usb_unlock_device(data->udev);
+put_interface:
+	usb_autopm_put_interface(data->intf);
+	return err;
 }
 
 static void btusb_mtk_release_iso_intf(struct hci_dev *hdev)
@@ -3171,7 +3185,14 @@ static int btusb_mtk_setup(struct hci_dev *hdev)
 	/* Claim ISO data interface and endpoint */
 	if (!test_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
 		btmtk_data->isopkt_intf = usb_ifnum_to_if(data->udev, MTK_ISO_IFNUM);
-		btusb_mtk_claim_iso_intf(data);
+		err = btusb_mtk_claim_iso_intf(data);
+		if (!test_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags))
+			btmtk_data->isopkt_intf = NULL;
+		if (err) {
+			bt_dev_err(hdev, "Failed to resume or lock iso interface: %d",
+				   err);
+			return err;
+		}
 	}
 
 	err = btmtk_usb_setup(hdev);

-- 
2.56.1

