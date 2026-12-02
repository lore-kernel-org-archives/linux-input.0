Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796246611;
	b=gJdlKpOkNh6Wx5NJTFAgRZ2FU2zQoQzhZp9UF9rrgJt2l4drMJJnlPIpghytD3wImrjj
	 80s5SokEGgSDZ3qhkKeWzZTWTr87ZytqyXiocJMfu4Gu3SR1m6ubdTXevZpaEpspHebrU
	 1p5WheY2brhQEM0NLWOLVqr5kHP5rxlzIxyLPDE5ilcTFesYrPBLsAGs+3YdqdxO3e58A
	 dS0FtNcQzkiAK6z6iULDeQs8f0+nwGiKqhKD6gaunUNQ1DgjKjoFsdQjXl/dIRM5Tufc8
	 OZZ40Hij4ulzBfeD4g/ZRBCmf7Un+nSctytaylbn7Sj7FrapKiNB5X94JSlbLRJKcjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796246611;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JCKDkSgfcIHbM78Tw7V78fMGBDlEzYYo6CFXggEYNsE=;
	b=gWHlhEBq6q0iZIfC0YAd25/2XOPYYZsd+Kjh+Ojbf9t0tKzA0MAIQTs+MDTCLpKSYD1k
	 ZM9US4Rzw5sFRvfEzrvd0Aohf+oO05nfSof+FbzXzU/TtZ5porFGZdJ5txyqh/u5usK/v
	 emuPE4f8eR/YH24Zq/Xon8in8RAZWNG9ovpZbLAcrOJnwBg5jrJUxHCzRsNDX7k2u9pmM
	 PaUTOltvseCIB8WgijeUAs4CbKljOg5tJAbNOET+k+N+1sWjHlatiVs4xSywd68B2Dw2b
	 vMC+YEvOLNr/E0s6JAuSJw7OSWHatnc3eQVuxH5ujCt9jWY6Lu3Mx9zMztsVTZXs3WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6FgXzCK;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C21606A334;
	Wed,  2 Dec 2026 21:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S6FgXzCK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796246610;
	b=I23O3/NmLHt9I+CBv/Cyk2R6d4JBIYnpOb7V6Z1EIllN7B5tK/2PxiYhygv+6bjmy3Bw
	 XGYI3QeF4eOU/8Z9gSK14Dt9yzvySkUyKvVNEH2tSynUN2T8/pwGOaLWN9dmOvHbjzo6P
	 e02F9RXs6Sj60qyatMrLK0BHc7LoukPnZD+ROEtTNC52VQO22g7XXIeX7C1or6R7scqSr
	 mvrFF8zPlhU2LID7mEMQ8HvRNUTwqgFXSYgA0fGPYIcjCC1Jbdkp0k/5ltTXNI1+B0QNw
	 ACWrFozOEm3x20jJjxeT4iSncvDUHNAg0DFJKpTEJ8GwzLh/08WxlwMYMMEeRNDQ/Og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796246610;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JCKDkSgfcIHbM78Tw7V78fMGBDlEzYYo6CFXggEYNsE=;
	b=ZhUewIci0eQ8hzNXjTGrczHVQEt+0hghT4ilpPouAZUG5PO9OiKKi1bRe9T+VXx+9rHN
	 m8YqiER7a6mefvBlg/6tWxXGEPlW8O6mhkTckbh5EhSG7hX4PX2FbZkPqGXVCfzwghXrH
	 4Mx3u91/4QqKjBBFszuLfNbR0MHgcT44sVtdGxyQfpKXcx7Oa/M8q4IRT8h2RsHcNlETI
	 S2qkzqrpjg7AIyVwwfvJWy+UX5jaZ0NrpwWqsmxHOIi5KLdr8JFNhEvwfPugf7qOuY5xo
	 iAwSM5JSLzGTO3IcW0ptl9G0d8ikXBTm+epfL9Hkyja+Buw7EAeWoeV9fH9JK1SuE1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56C411F00919;
	Wed,  2 Dec 2026 21:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796246610;
	bh=JCKDkSgfcIHbM78Tw7V78fMGBDlEzYYo6CFXggEYNsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S6FgXzCKNgrmZfRR4fUXWJ0YVMtSlfkgvv8azB8YLdUR3oC6s8whXoDhduVT8v1Pb
	 xrqh/B9HUhW1P++bWEHERVXLesAerXr8oaTKwtrTg3IDkhGpjbmCKrao6E+cd5s55t
	 caU7DUhXHLoB3lHL8/Z/eTtcTc9DQyp4ETD6hk3x6AY5QdBQ+laQRGpd7xmBKqHsdf
	 63X9SFEFZOmcoK4L7mkR0vD1Wv8SI86Y0AbVUIQ+o4RZeMrp3rZB62LZ2mnXZGaXlF
	 uA7q++L9HgLptH7l2IraTXbIAqHFJ2vhOrSosJmzxt/vUQgXV/IYg2v0+pFSowrrCn
	 TMC8ldMGQXTtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D61B24F681;
	Wed,  2 Dec 2026 21:23:19 +0000 (UTC)
From: Yassine Ouamer via B4 Relay <devnull+yassine.ouamer.proton.me@kernel.org>
Date: Wed, 02 Dec 2026 22:22:30 +0100
Subject: [PATCH 3/4] HID: bpf: don't copy a report longer than the device
 event buffer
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
Message-Id: <20261202-hid-bpf-event-buffer-v1-3-53e3b6ce8336@proton.me>
References: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
In-Reply-To: <20261202-hid-bpf-event-buffer-v1-0-53e3b6ce8336@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Yassine Ouamer <yassine.ouamer@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796246553; l=2610;
 i=yassine.ouamer@proton.me; s=20261202; h=from:subject:message-id;
 bh=rwlySCg2QJrOSbrHtoRKhczCeRy94IJddsOzzMYHJGs=;
 b=XE0CSTIRj7vsVR2mVrg3UOm5bCIgHjnLzoZuPzW7EkYrxEccxrMXgmoTdTTedBZ/Pm15Z13Xu
 +eUNHqP1US+AWJckZbmHpsjozFTv7WQagaQWvlk4J7xm89fv9VQ7Ekj
X-Developer-Key: i=yassine.ouamer@proton.me; a=ed25519;
 pk=gkJ91ZESe2vybH06g6rhwkRKLj/Uh2p1mvCXczI4azU=
X-Endpoint-Received: by B4 Relay for yassine.ouamer@proton.me/20261202 with
 auth_id=1727
X-Original-From: Yassine Ouamer <yassine.ouamer@proton.me>
Reply-To: yassine.ouamer@proton.me
Content-Transfer-Encoding: 7bit

From: Yassine Ouamer <yassine.ouamer@proton.me>

dispatch_hid_bpf_device_event() copies each input report whole into
device_data, which is sized from the longest report the device's report
descriptor declares, rounded up to 64 bytes. Nothing makes a device
keep to its descriptor: through uhid (as bluetoothd does for Bluetooth
LE HID) or HIDP, a report is as long as the device sent it, and the HID
core accepts a longer report, ignoring the extra bytes. So once a
HID-BPF program with a hid_device_event hook is attached, a device can
write past device_data, with data of its choosing:

  BUG: KASAN: slab-out-of-bounds in dispatch_hid_bpf_device_event+0x1a9/0x3a0
  Write of size 128 at addr ffff888002baa500 by task hid_bpf/248
  Call Trace:
   __asan_memcpy
   dispatch_hid_bpf_device_event
   __hid_input_report
   hid_safe_input_report
   uhid_char_write

Copy only what fits and give the programs that size; the HID core and
hidraw then get the report cut the same way. The buffer still holds the
longest report the descriptor declares, so only bytes the descriptor
doesn't define are lost. Dropping such a report instead, as is done
when a program returns a size larger than the buffer, would lose every
report of a device that pads them as soon as a program is attached.

The bug was found while writing a HID-BPF program for that device; the
analysis, this change and its commit message were written with an AI
coding assistant (Claude, by Anthropic).

Fixes: 658ee5a64fcf ("HID: bpf: allocate data memory for device_event BPF programs")
Cc: stable@vger.kernel.org
Signed-off-by: Yassine Ouamer <yassine.ouamer@proton.me>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index 714014560fb8..df4c30dd6c05 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -50,8 +50,15 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 	if (!hdev->bpf.device_data)
 		return data;
 
+	/*
+	 * A device may send a report longer than its report descriptor
+	 * declares, and so longer than the buffer: the programs get what
+	 * fits, which holds the longest report the descriptor declares.
+	 */
+	ctx_kern.ctx.size = min(*size, hdev->bpf.allocated_data);
+
 	memset(ctx_kern.data, 0, hdev->bpf.allocated_data);
-	memcpy(ctx_kern.data, data, *size);
+	memcpy(ctx_kern.data, data, ctx_kern.ctx.size);
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(e, &hdev->bpf.prog_list, list) {

-- 
2.53.0


