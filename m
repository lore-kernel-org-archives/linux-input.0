Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181821;
	b=rZJZwCzHiAygSLFRlKalj3bDcG3xj7wVlo0vkxHUVBB7nv/C16yUy68ot3DXKVMM5f20
	 DljLQTihmMm+Wig6ajC3NX2O68zWgUrzJxPTvT0VZdK5TWWKZ1F7gf4Y6LYg23fRnYVV3
	 L/nXOIqw/7RQgBGFJuowookADXBhdVItWPGkqMep0iBhQSSRLxgEVtMcolI3c26GJlzNj
	 jgA4TdcXwOkrVqI6KhF+FPswfP4pQBzrVg51QT/0EcYbs7/61/Nodmq9F19+G1vgqCN0j
	 ols7kYcp0OohvYNb5rkEL36W9PLrJOGgNdVpZH5JFFDsVTiFoENNMXRIuJcmq/gaaOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=H05I5Bd/ogDSgMKaH/vCvsLqQThAfr3X27C0TqVjaVE=;
	b=lIM/CruDzoqGjOihX3VX7lSg/+KyH9JNkl/egbBReyZUlSWuoMQCpVaYjP2/vUHYBciz
	 +lrhrIkn8hTgUgFXnOL/Zkv6+wZhdjlaD9QafEVRa/Uwz2ToH0Y7R+u87/j7gTGQYIeuv
	 zR+J2NrC2ZJhtnZIF0t3AP7QtDH+VDJdxLbL9e4892aqT0rL5jOapdDXcCdrsFHoW0U77
	 hSNO+1RrT48uHANNSCKGB871/Eexi2Cxqapuj/Si+6HlzRa6QYcyPYbFF2FfLyhpcJ4pH
	 X97xPbKtUiZuSe91398v8SoVCO+yoRbbKvSp3ER/cFSLwdCg7kVOFJYCaxWr7X7QJ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbgPPV8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC314606A32C;
	Sun, 13 Dec 2026 17:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NbgPPV8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B7B1F00936;
	Sun, 13 Dec 2026 17:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181821;
	bh=H05I5Bd/ogDSgMKaH/vCvsLqQThAfr3X27C0TqVjaVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NbgPPV8sc9NBIWyRicCwY02jq5arZMSwSGtDFsU+PIc35+STBFMVPlNXsB67pgb5R
	 FzzEUCrcWX3Lxjylo6d4HVgGXksECWMKHx+G+e9iWq5r3e42qhT8OL+gtXUvBTtkMI
	 eSxembNLn2ZJ72lDSFvj+r9tdVa4ReENpjmRSCN+t8esRgcayYGc3uK3eR2rhkvkJ5
	 e/GNnnCu+R+IFzMKodBobFsd21OGEilbiXOzwAFLwBtqSuIG8lpFzRynzZdEnvXQK8
	 Arfcs/cDmtOeRZ+g88gbgsFBX6B0pAOVcf0QZr9bUzNeyK5s4jWqMLvWyly12UtgFe
	 wjTjMZkQqflTw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andreas Gal <gal@cs.uni-magdeburg.de>,
	Vojtech Pavlik <vojtech@ucw.cz>,
	"Zhang, Jun" <jun.zhang@intel.com>,
	"He, Bo" <bo.he@intel.com>,
	linux-input@vger.kernel.org,
	bpf@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 8/9] HID: debug: Hold driver_input_lock while dumping raw report descriptor
Date: Sun, 13 Dec 2026 17:08:16 +0000
Message-ID: <20261213170910.3500930-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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

hid_debug_rdesc_show() reads hdev->rdesc and hdev->rsize and formats
the raw report descriptor before acquiring hdev->driver_input_lock.
When a HID driver with report_fixup() unbinds or HID-BPF reprobes the
device, hid_device_remove() and __hid_device_probe() free hdev->rdesc
and hdev->bpf_rdesc under hdev->driver_input_lock while the debugfs
entry remains accessible, causing a use-after-free in
hid_debug_rdesc_show().

Acquire hdev->driver_input_lock at the start of hid_debug_rdesc_show()
before reading hdev->rdesc and hdev->rsize.

Fixes: cef0d4948cb0 ("HID: debug: fix race condition with between rdesc_show() and device removal")
Closes: https://sashiko.dev/#/bug/linux-31c0bbf2-e4e7-41e6-ab3b-0d17dfe45389
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/hid/hid-debug.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-debug.c b/drivers/hid/hid-debug.c
index f44e6e708404..56207dea4aa7 100644
--- a/drivers/hid/hid-debug.c
+++ b/drivers/hid/hid-debug.c
@@ -3654,10 +3654,15 @@ static void hid_dump_input_mapping(struct hid_device *hid, struct seq_file *f)
 static int hid_debug_rdesc_show(struct seq_file *f, void *p)
 {
 	struct hid_device *hdev = f->private;
-	const __u8 *rdesc = hdev->rdesc;
-	unsigned rsize = hdev->rsize;
+	const __u8 *rdesc;
+	unsigned int rsize;
 	int i;
 
+	if (down_interruptible(&hdev->driver_input_lock))
+		return 0;
+
+	rdesc = hdev->rdesc;
+	rsize = hdev->rsize;
 	if (!rdesc) {
 		rdesc = hdev->dev_rdesc;
 		rsize = hdev->dev_rsize;
@@ -3669,9 +3674,6 @@ static int hid_debug_rdesc_show(struct seq_file *f, void *p)
 	seq_printf(f, "\n\n");
 
 	/* dump parsed data and input mappings */
-	if (down_interruptible(&hdev->driver_input_lock))
-		return 0;
-
 	hid_dump_device(hdev, f);
 	seq_printf(f, "\n");
 	hid_dump_input_mapping(hdev, f);
-- 
2.56.1.987.g2ec0ab4260-goog

