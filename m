Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933908;
	b=OTCzY8NzIbIteaIkYAKxGboOQusd695y63WMIe+NA07WpN/Xx7teOGys8knqM85HCDnj
	 eIXNJHWZ8Cmea8bF5wJWriC3UspAXfMm2DhvbkmjPUcLnmrCOzBS8OQ+xNZfVrq/hmrxp
	 T2hlwoo/0Wm7O8dMKJojvizCBTiu4obUsNvN4FYIbo7SRRc5JfZP4GK2c4eW84KR/ArIK
	 /LAGSZp6hLGQwPDkXupWkRzDiG3pLMPJiPnF/eSvH+ljgg8jpbUIOAQMmhqan6oVCLMXV
	 BzROY4TXcXYcLgOcOU18mwaV/d3Lffu9Qia5UkXbWE9wauyLSpThGzYs2etUb6P03+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x6VS9ci4GasxZdV4eWka25IBKYYy6p5l0Wlde3TwGuA=;
	b=akPxhliCRWmalTRFd9L0pEYJ9+7JOalYsJiUaYHus6k+kqM0pETvddPtEVlCrovDgxEJ
	 9z9Ex+sZgKPGtUu/91eobtic4mfCTb66sCdP0h3UJhUNX37ePrtgUPTmeQgmCBMUWjHzz
	 C8Lp/kce2j8kHilW0zIhlDzgudvPpGLid6cIbwFSHlwHARij8Et+soxbNttrJA7QuAqPc
	 i6b/GLYWuDvTk97CJx8SiLPQNlvki2rClUImo3dpUXUkpoRjjLTc3/0Uf5ljFTa6Xu4eY
	 j5ftbBJWCEG7GmiYmQ1A3CABLttSZVf8qOI/jsRZG/URssOPjZvZrU8hE2hId9Sg/+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfRrecd5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132EB606A31A;
	Thu, 10 Dec 2026 20:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BfRrecd5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8AC01F0092B;
	Thu, 10 Dec 2026 20:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933907;
	bh=x6VS9ci4GasxZdV4eWka25IBKYYy6p5l0Wlde3TwGuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BfRrecd5aANmVNZ0+xe64nOAsKpvLylCgrC7cNppr7SsHwiysQadFwOn3ZtqFAH6O
	 Svo38wL1VJlmSvywHbKSD01wOz7FPW8bx0p9Ku/+gL1Rq02tIxMnypb1Ar2+uPDr3I
	 /4KcrlTXj0rND4MhKwxnRuuFv47lNQI974tmFG4mgB76Sjrk0gtZYWI8zP9GsetFG5
	 RE4U8US3the0+gPeKDsAyFWTOm6Guk0uBOBB/Wnr7EPwnsu/L/BhFAC1s4r7+Q1ofR
	 s6BVWf7atZcnU1a7VLBgt5epDZzTzxxsNWhA5SdRZBUL+6q31Q8+7CQ30t+ZooX0dc
	 goVm0inpTyR/Q==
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
Subject: [RESEND v2 09/10] HID: debug: Hold driver_input_lock while dumping raw report descriptor
Date: Thu, 10 Dec 2026 20:16:20 +0000
Message-ID: <20261210201714.3623433-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201714.3623433-1-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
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

