Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.64.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342551;
	b=4uoWYxp8+HNv8G7hEnKutdD7+rJDsj3tUaiQ9bkeo/Q+2Hts6RcUBHIQSliuBZy7gOrZ
	 htflbhfKn8wKEuICDQaLlPfT89tsTQfLM8htXMYjwUMGCTA01iPM9GRXNMDfw17MqjI2b
	 jcA6e/A+UH3Xjxc2tOjCv82KRYvYj16fiRkiqh2LYIKgVKUKiaEBUs/yWY1GISok9+4o7
	 0Z5MJSGC6XL1NjhvTm6Z7M/JgcaEnoZNl8hXW5R5HMjjR2BRN3BHTkK5UjwtdaxnIKeE7
	 rRtMUpY6wlb5/jTLIw6kW5j9+97DJDSAhi20ETVkk+ACuiBW5Kx33td0P+szAGxe/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342551;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ:X-Apple-Category-Label;
	bh=ARL1lscOIKWTnsnNiu6yOcTxJ6Q/Iw6zYcJWPoYJmIM=;
	b=qR6Lpo1K8kqjwrw3hbZK4Jpd+ekE9vqyFYlGmOlUD1pVWaiofauhAc0f86x2ECRr9xNY
	 m4uk1pdn1Gb2Zt3b+x3+AhPIlwE5xyHm9tQPN9e3bRW68Ow9yjbmC3COYbCBazTKCnL6K
	 pXpkVmOrvpb4zq832c/s2xXjZy/jiyc9B+d9d91psdHMPLn5cJUUY123P0EAwe5ctIXyw
	 aG8lHbimegq8ecSlz/J4eiYhUL5Yr6pjdARBQpOJMY0Y2pPz8/av5Hllgue7/kpewA4tt
	 61/ZRFyBe982RMdZkPEUqUrUZGM5Y4ym7bee3NP03OtCMh8GiUUq9M6FRWatYP0SJbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=NYaQ4Mcm;
	arc=none smtp.remote-ip=57.103.64.141
Received: from outbound.pv.icloud.com (pv-2002i-snip4-11.eps.apple.com [57.103.64.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A349606A322
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A349606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=NYaQ4Mcm
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-6 (Postfix) with ESMTPS id AE4871800571;
	Fri, 04 Dec 2026 00:02:17 +0000 (UTC)
X-ICL-RepId: 01a23e5b-e00b-7372-8e57-d1982eed3c6e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796342550; x=1827878550; bh=ARL1lscOIKWTnsnNiu6yOcTxJ6Q/Iw6zYcJWPoYJmIM=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=NYaQ4McmRe7qytvhX6jyV7W7n+hFkbTkrIkMpYDYPr/Iax6VL3cAu3mufL0Ib4Mp51C5fqFoEGNPu2K8bXoXp2q7hb0g7+kDV7KGeDTAbjsmz+EK5OAXg8ywASHCwckA6BtpIxuPwDsLLGl/BY5Rn4VnPNGX1okR8dtjjrcrMAV+JlrsZdxoczdcdPZ8FOs6FBEsAhZQLkSp0iPLDhxfdQu3G/yTFSdnTEjEUt+raZqnYUwxMtGP6sS9AcY7L04qp1KE6l8RZxqm9jniCgoc7vP8RR3v45mlBDTZsVeh503RRqyOuABXaq3ALhYQOo1wgrA1IDafBI0mqg1XogsDbQ==
Received: from 252-PC-L.device.rit.edu (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-100-percent-6 (Postfix) with ESMTPSA id B848C18005C0;
	Fri, 04 Dec 2026 00:02:15 +0000 (UTC)
From: Finn Zeruhn <fzeruhn@icloud.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Finn Zeruhn <fzeruhn@icloud.com>,
	stable@vger.kernel.org
Subject: [PATCH] HID: quirks: add ALWAYS_POLL quirk for Pimax P3C headsets
Date: Thu,  3 Dec 2026 19:01:51 -0500
Message-ID: <20261204000151.13000-1-fzeruhn@icloud.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-ORIG-GUID: 2M0R0OcU9Bocd_WQZD1f3icfmXoA_kuG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX9o7jBYhE8wQz
 4CAHRGMc1o6zbIjC4t/L5YYojZR2TNHYQ5sGPKPVqukL4FmQ1nY5DreObQ1/Q6j2GinklAa8Mpy
 rjfbiDmF8wc26RDf+xYD/7kRa4A4K88=
X-Proofpoint-GUID: 2M0R0OcU9Bocd_WQZD1f3icfmXoA_kuG
X-Authority-Info-Out: v=2.4 cv=FqWQbGrq c=1 sm=1 tr=0 ts=6b12030c
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=UWokjQvqbcQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=beLEQGMwZPMEN1sKVEDc:22 a=VwQbUJbxAAAA:8 a=v3ZZPjhaAAAA:8
 a=rNSSJbFUstGvOrKbeuwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX5WyrynsOL2SX
 7ZNLlmYA9bfuRJ7ji2t3P5VpSsO/czubUo6+EZ2mU7Mlhkn8iLRVvLKSKboVYSxAg2z79yDSUpk
 mvUm8kWt2pBCDpTVYm4paJpfKjFMM3mfBZ5y3n0t7nVaPrbS44zg1RCylZTooLyci9fKYvptmH/
 ZHQKZYpui9F2CEnjAFebV0Pw2dTxr3/I112QdnuW8svibHSjFjmS7tSPoA5wsH1viq3AePFHGOw
 lHR5yONg6o9pu0wjhrv1VghyoJIPdTLx5zTfMKVHBbm8pNJcYFFE3waXTLFglXEmfrs1XyfoCmL
 ANRUvPBPdHCXiI/NUgx2/klpnNO/qOOd2Ly3LRw9VXRbG0S8/ZKEoet3TZI/AE=
X-JNJ: AAAAAAABWUWYJ9YbLTfx/PWYZg+gnQ+zbN0Sv0QKjjbNOU71ZiseMb5GjCuu/gM8a544MN
 Gf8xv3GHOlzBrfE/rrqmX6KEl/GC/QTYtQC4kwydEEk9jUj5oAIJYq0VG8a24F+EeeQI9N
 aBnoDptaIO9rX7ayjvqDTeh+FMUxGzNhkfFXzPyTJMBqza5s77omZteXNw0jCvGOnVpAjR
 CoSsHxtAbBGNYl87J8YmqiKFYGl4Eety/kEqO46T7f38PXnYyZHcLagsjGRxmqNGLDx5pf
 pbP+0BYiZqosBfwSzcD0YYyvTxjto+nMhLWrrli2z4WmCgCuLNKQv0GRaRRoMO7jXqjAOo
 LshoIj6Ww8S3nhwYNe+kA6Udkhyf7EIcbnG+6Z2K160DppGAK4C7bwVA1J30d9E+G3Ec5O
 2wc0RWo9JbDmVEyrzFnyBh1fa7jwMnhlx2om5UjS3G5XN+PJA5DbP422nyzbrcur5srszm
 ZBAihZt7HBfnrfimDktLN6d1/Si45sMXxjdM74JXZb2qJ0c4hPgi2IarYzQyjtf0Gwi64q
 0bJ++lylucT1ooVDaBrsDycl5KsfqvJTxSKC1KOlCa3SSpbMe7LA1IXBvpXyXe0taMi1qT
 OtA+Vl3JW3ZMwxMQ/D+nfx5j99A1QTbhSqW5KAY7LIvP7fMaT+7t56/yIWbSkSQi8cXEv0
 ZFfOzLhIucpQiHiC3xTz5kOJi3w0SuAjDigs7PiOfJ7y7muVdVjqRN3Vkvy3behReUClzL
 PkrX6wKQJJknxRgOFec4mhlCsTbARYp7m2nCWI4nXd1SW676lBLa8HDifUqAbh6GJSHGuy
 oT1Zt51aruyMqrNXZEjUHAn4QBuNi1RK/gpDhgWKTU3ZtgJyfFwR5V1F8Wamwf5S96uaZy
 78M4FOwBr4XdYJDKDbHo2n+DH4xcrp44vc5QxJ3SB/U48u2ipPlIllqJBI90b6HOI9HGwV
 ETbVoaCq4EwXWI6dauq5f7zrWuuB4ZTZecKUY5vCBMTy9i94I8JvTMSISKq1UvMFuUMCgb
 qNktmy/7NUA1ImDk5MpnUFoMtSaTHDyKfknpdW/4Ww2IPHHiuiDN8EcseeACWees1SnD1G
 ikf2UCcFfOumX2WwwWkMzo4zx3YdxR7SGKdnKRo+e8zXuu+n59T4G1G8Arm2voV/SlfHeq
 qLpfJRiDA1aOLr2fyuSnmQNZTlwu1wKPOML9neNfTkksZPh57CCOzE9r/JtYD0IY7P4TP7
 iQDuODStoE5g
X-Apple-Category-Label: MTE1NzgzMjUxMzU6JGNhdGVnb3J5JF9QZXJzb25hbCw=

The main board of the Pimax Dream Air (34a4:0044) streams an IMU report
on HID interface 2 at about 496 Hz from power-on. usbhid only polls the
interrupt IN endpoint while the device is open, so otherwise nothing
reads it. The firmware's queue fills up, its USB stack soft-detaches,
and the device re-enumerates every 5.1 s for as long as it is plugged in
and unused, including after a VR runtime that had it open exits. On the
desktop this shows up as constant stuttering. dmesg shows the
disconnects without any error, and the board itself does not reset. The
Dream Air SE (0042), Crystal Light (0018) and Crystal Super (0040) are
the same platform and get the same quirk.

Set HID_QUIRK_ALWAYS_POLL so that usbhid polls from usbhid_start(). The
reports are dropped in the kernel while nothing has the device open. On
a Dream Air with usbhid.quirks=0x34a4:0x0044:0x400 and nothing opening
the device, there was no disconnect in 10.5 minutes, against 40 in the
first 4 minutes without it, and the board stayed on the bus across
multiple starts and stops of a VR runtime. With the quirk built into the
kernel, the board also stayed on the bus after a replug. The cost is
about 494 interrupts/s while the headset is plugged in.

This patch and idea were proposed by ultradev in the Linux VR
Adventures Discord.

Cc: stable@vger.kernel.org
Signed-off-by: Finn Zeruhn <fzeruhn@icloud.com>
---

Notes:
    usbhid.quirks=0x34a4:0x0044:0x400 works around it on current kernels.

 drivers/hid/hid-ids.h    | 6 ++++++
 drivers/hid/hid-quirks.c | 4 ++++
 2 files changed, 10 insertions(+)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f841667078..60148de2e9 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -1242,6 +1242,12 @@
 #define USB_VENDOR_ID_PI_ENGINEERING	0x05f3
 #define USB_DEVICE_ID_PI_ENGINEERING_VEC_USB_FOOTPEDAL	0xff
 
+#define USB_VENDOR_ID_PIMAX			0x34a4
+#define USB_DEVICE_ID_PIMAX_CRYSTAL_LIGHT	0x0018
+#define USB_DEVICE_ID_PIMAX_CRYSTAL_SUPER	0x0040
+#define USB_DEVICE_ID_PIMAX_DREAM_AIR_SE	0x0042
+#define USB_DEVICE_ID_PIMAX_DREAM_AIR		0x0044
+
 #define USB_VENDOR_ID_PIXART				0x093a
 #define USB_DEVICE_ID_PIXART_USB_OPTICAL_MOUSE_ID2	0x0137
 #define USB_DEVICE_ID_PIXART_USB_OPTICAL_MOUSE		0x2510
diff --git a/drivers/hid/hid-quirks.c b/drivers/hid/hid-quirks.c
index b4de1a6de2..9edb92ab1d 100644
--- a/drivers/hid/hid-quirks.c
+++ b/drivers/hid/hid-quirks.c
@@ -172,6 +172,10 @@ static const struct hid_device_id hid_quirks[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PENMOUNT, USB_DEVICE_ID_PENMOUNT_1610), HID_QUIRK_NOGET },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PENMOUNT, USB_DEVICE_ID_PENMOUNT_1640), HID_QUIRK_NOGET },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PI_ENGINEERING, USB_DEVICE_ID_PI_ENGINEERING_VEC_USB_FOOTPEDAL), HID_QUIRK_HIDINPUT_FORCE },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PIMAX, USB_DEVICE_ID_PIMAX_CRYSTAL_LIGHT), HID_QUIRK_ALWAYS_POLL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PIMAX, USB_DEVICE_ID_PIMAX_CRYSTAL_SUPER), HID_QUIRK_ALWAYS_POLL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PIMAX, USB_DEVICE_ID_PIMAX_DREAM_AIR_SE), HID_QUIRK_ALWAYS_POLL },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_PIMAX, USB_DEVICE_ID_PIMAX_DREAM_AIR), HID_QUIRK_ALWAYS_POLL },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PIXART, USB_DEVICE_ID_PIXART_OPTICAL_TOUCH_SCREEN1), HID_QUIRK_NO_INIT_REPORTS },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PIXART, USB_DEVICE_ID_PIXART_OPTICAL_TOUCH_SCREEN2), HID_QUIRK_NO_INIT_REPORTS },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_PIXART, USB_DEVICE_ID_PIXART_OPTICAL_TOUCH_SCREEN), HID_QUIRK_NO_INIT_REPORTS },

base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
-- 
2.43.0

