Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721438;
	b=Gy5QqM8hKok3XKzAcCq2L3A2Q4XEYY1m2u+zm3LAOhDIB3PHf1eF0FGRdPNO1vIl7Yfo
	 MDZ1vUhsk8ZwjAM9eVnoUARHSrBu4/0bTlf5a22LoDudsWF/A2ivEqQQRBnkpUHBeihDC
	 cbbxVEBNsN1M9QTXGpbBha2phYG1DZ+7FJt0HFHHzEPSdR864niyNzRk3MCySpd0lHrGr
	 hVlVEqmbuyvmIA5tNHFddcLlpATC1PWtWsQ/krXF7/Pa6sR3GIPp+Vz3FC17R2yeotKxH
	 V3Oq8McaKATmchGGeWcSEolbcMj0E87IWgQG1Q04g2V48j+AhBwOZ+A+oX6UGNjVe+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721438;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HALGJd04yEPRGPJCb5tX7cpg3BS8I8a+UPV8wAeZp1Y=;
	b=4ffHkOdea8yQnLT4Wkwa0Qm6/Ue3kDI5hOgnf2IkPMcuQ5OcnQNcqfi68EnWpBlJt70Q
	 07RIDfAej4GCIp3yQoN4uX4h+x5vJisQLGk4j1mE3oWkrSSp5LmoCx2OQkGHrjjQLR7Fq
	 Ejmxc4YSP8JgZIb2UIHzj81z6bWkR43O4TCYhXmIyDV9xEXX75CxfrQ6nERnklM8I127X
	 1nn31JT03AMbmC9gXIdVD/yNs8kYeXZRzdZBVzRcKE2wDqXcAr2K/KNyqLUYpcs46ycb2
	 aHlRg+bUdNKEDguo2WNXeyxQVAOti/5q5uvxKLynKm7MjSNLRg4ml1f7qh8RruvkoMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=LEvmkPrK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xEf7g7C6;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D27606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 23:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=LEvmkPrK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xEf7g7C6
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id E1B9114001D3
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 18:03:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sat, 19 Dec 2026 18:03:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797721436; x=1797807836; bh=HALGJd04yEPRGPJCb5tX7
	cpg3BS8I8a+UPV8wAeZp1Y=; b=LEvmkPrKAlHVnEVeG6lXu7DL2ZRguWJMig8CN
	uLUopb2FbuBIH5GxyEC8UC/lpxe+AjcwdtssyC9eC293ENiw8xc2iI8qN58g5xHU
	rbKjHK2NtTUdFhqhA+YXMPWvYfqvYCHJFDfsuRag6V6gwmWHZZRBos7gdie9pH7z
	ZUK8KjeTixuCpdRF+zVzV4t8FMY35JJY8T+aJfkWd+Sa+G+QPubQgXuJnVYy31OB
	/Gwy13ctbjBNKRilhsPcVy++DBRUlQoZiTZxu5Dn5h5Eqcw9bKhODUW/2/il7Icc
	tAkd77hwlTK6eJ2l0W1Xha4M8hUXdgVbvBLcQXmw7xzV/RsXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797721436; x=1797807836; bh=HALGJd04yEPRGPJCb5tX7cpg3BS8I8a+UPV
	8wAeZp1Y=; b=xEf7g7C6gSDFY2x84Oyhl6/refDD0kB9hJzeXnGGghTu0gTIf09
	LLjOQDjIMlQ98KgJGMOgVtAfO2rpdg0ceF/+6L2whRfI+mVS3P9PpqAaVmHu+I7Y
	H2bmk2j3CDkG4tQlJngYkI/52IIWnIECNDUXOFn6g/IymQc4qbkZne1QMEQ2aWEU
	L68/QQp5oOiGAEltP/pr/rNaZvTcs1DUAfKlBC4NRDq5vw4UKHZXTFTv7vIibEIh
	fN7V0EFizxGSWdQ8ikQ4TAunfaMdDPGi4qmWK1q6dFyx6+cEbZdVquWjfrnBFOzU
	VFuZLVqiawzcz8UAIvSwIkyu1TKnc5+LlUA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797721436; d=fastmail.com;
	mf=PGdyZWVuLmtvYWxhMjk3OUBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:FUpNp2+BCWNOIxW/6qK7S3bG19vErCqSgCJi9RFTbM6hcUn
	M0CHC3y1701vKCJ/ywMRsrys5iD4DplaCBnOWiVm54U+86B+ZAXbIJ4mjHigkKCG
	fr+muK7q8spCNeMQ+YgHtxl7rGwfha5IZOpDOC4Npvhp1va5MYEIlcAPNxtxU9w8
	bXi69PH6VNcsC0t6hfrqGikNwQlCAbv0qFEngtZdLRqGm7npBLzLH5drtGTZi7xB
	dld7AF96BxKGmOn9iUoqFk8ijVj40H3arXNhxpCZdppkteRP/uNX6pmIKjHA+97T
	9+yX9qPW9IUH342ZVFCC+zD/w9KeBKk2G8HGMtQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:FZZm1+DQgvXj3r5jPivorWHQJPWQIvZ92we9uSGqvfA=:rHY0bRQXESfYkejcWV6jr2T/VsoFIQk3HBkPimHAVgg=;
X-ME-Sender: <xms:XA0na0O9rXAi8ZrfkFoGGE8HpCBsUBVjGdjGjBMFI8R6gEGeUGF8fg>
    <xme:XA0na7o1dzRJOtkt4rZd44I-H72-5A3tSZx7aDhTz9eT2YT8XB2V-6fGvF9UVGe_k
    tbcGJPr5pqpgwBNDMW0AeRJ57mWhAru4hIvEG_lz-0dBenCg5UMUzDs7w>
X-ME-Received: <xmr:XA0na5fQM4yLCGfJbrDv1OpjVeefiW1o0X7pYwRNS959Ry5cmUItxH3jyR87-2U5CTXVAjxp2SCQyH_a6gE>
X-ME-Proxy-Cause: dmFkZTGqi6gKDqKQnR8fp2BxDD9HKEG0RMC9rwu/+52Bka5Fiw7xulOWypH8sJr1uD0LSh
    R7Wv4oWq2M91o9IRtNPRab3eGRK1diI+RqvhkYvA+DVVX2yIIMUS+yyxhFUzw4P8E4uLK4
    X9G0e/bX8HGZEIJWSAAQaaBSh2QQjdMn1fmc3MS5zsFpJuvy4lEQxQo8Rk1TZtinmbDb2W
    zsj5UhO/brlCTZM0pJnFyEy7SQyUGCCnedUedue6txLS2zhAUh9mjaAWZLl7rRHKobWfpy
    EVmB5+ngbn6k9/oS2HpMkH2/TGieVjVMSFrmwKlDI6/kWj4Rig/b/3/gbtTKDk19PCWiqJ
    /wBFMnSiRTy/v4262UHt8GboBeNc35jP0YhlEo76vVry5ZBoBjnLwBFBp1cqkB2lIfJI5v
    J1JSkwLB8oUmCIu36YvhbKvGPAR10Bl7AzVAQiPwo/RR+dym/1CXnLTniRWhw1pqNTW6Rg
    8OAEDrQEw+As6R1LKmxCK8861+LFA6LPrOVTIwJ4X7qxLaKehbwJ3qK8kf9+lSufk10szR
    hKBfr01uqScq5WsLM3DlZ+b+dA42oviI+YJ/7ySITt+e2QF3UD+PipZLvvXtelYY8IYgK6
    Uqc5lXB2+W9TSXKusJV8jBgHIuoXBHBk4Td8aR6AczXnSAGCJ693lXjH2PrA
X-ME-Proxy: <xmx:XA0naxTa-M5eVWjLVWIyxGPD5IgsCpw2t1P8xMgJEBr63195PEtC2g>
    <xmx:XA0nayYuLYqjAqjgroEp6TLltSU7dUNH6kZBop4QDbDenXMRYOPFIQ>
    <xmx:XA0na0fFI3pGni7BEC7uBp400Kcy_2JV3chMhl1Sc02dZ4k_hVCOAw>
    <xmx:XA0nazKHeSf--funEOa90o3hOe1OegahbTIOWQwuoJdDcc9ajAMpcg>
    <xmx:XA0nawtN52psNjiFa6P8tUreXNoJ3J9bLe96MBGzcBN1KbX652Vb4GhT>
Feedback-ID: ib51446d9:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 18:03:55 -0500 (EST)
From: Ana Veto <green.koala2979@fastmail.com>
To: derekjohn.clark@gmail.com,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Ana Veto <green.koala2979@fastmail.com>,
	Kenhou Iijima <kenhou@kenhou.net>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7] HID: hid-msi: Send a uevent when the MCU changes the mode by itself
Date: Sat, 19 Dec 2026 23:03:47 +0000
Message-ID: <20261219230347.56003-1-green.koala2979@fastmail.com>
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

While View+LB is held, the MCU of the MSI Claw changes the M-key
function by itself every one or two seconds, and the controller can end
up in desktop mode. The MCU reports each change in an unsolicited
GAMEPAD_MODE_ACK. The driver stores the new values but does not tell
userspace, so udev rules that set xinput mode and macro M-keys again
(for example InputPlumber's) do not run until the next probe.

Emit KOBJ_CHANGE from delayed work when a report that the MCU sent by
itself has changed the stored mode or M-key function. Each report that
the MCU sends by itself starts the 2.1 s delay again, so a held View+LB
raises one event, after the keys are released. Store the values after a
successful SWITCH_MODE write, so that the driver's own writes raise no
event. When a report comes in during the write, read the state back and
emit the event. Read the state before each write as well, so that the
field that is not written keeps the MCU's value. A failed read fails the
write.

Tested on an MSI Claw 8 EX AI+ (0db0:1901) with a v7.3.6-based kernel
and InputPlumber's rules. Mode reports that the MCU sent after
SWITCH_MODE and query reports written to hidraw, 1 s apart as in a real
hold and 2 s apart, raised no event while the reports came and one event
2.13 s and 2.15 s after the last report. Desktop mode set the same way
raised one event, and the rule wrote xinput. Writes through sysfs raised
no event.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Co-developed-by: "Derek J. Clark" <derekjohn.clark@gmail.com>
Signed-off-by: "Derek J. Clark" <derekjohn.clark@gmail.com>
Signed-off-by: Ana Veto <green.koala2979@fastmail.com>
---

Notes:
    Based on hid.git for-next with the series "MSI Claw suspend, resume and ROM commit fixes" (v5) and "HID: hid-msi: Guard against delayed 0x06 MCU ACKs" (v7) applied, in this order. This patch depends on the second patch: without it, a second ACK of SWITCH_MODE can complete the read-back after a raced write before the MCU's answer.
    https://lore.kernel.org/r/cover.1797555152.git.derekjohn.clark@gmail.com
    https://lore.kernel.org/r/20261219155933.21417-1-kenhou@kenhou.net
    
    v7: rebased onto the two series above, as Derek J. Clark asked in the v6 review. In claw_remove(), the mode event is cancelled after the removal of the commit attribute group. The series moved the resync check in claw_switch_mode() under mode_lock. That check stays, and the same check before the read of the state returns -EAGAIN during a resync with no query to the MCU, as in v6.
    https://lore.kernel.org/r/20261215183142.777920-1-derekjohn.clark@gmail.com
    
    v6: emit the event once, 2.1 s after the last report that the MCU sent by itself, as Derek J. Clark proposed in the v5 review. In v5, each report of a held View+LB raised an event, and the rules acted while the keys were still held. A failed read-back after a raced write is logged at debug level. A change that only the answer to the driver's own read shows (at probe or on a read of the attributes) raises no event now, as Kenhou Iijima proposed (in v5, one at once): in the test, no event came after such a read or after the next report of the MCU, which changed nothing. With the race forced in a test build, the read-back got the MCU's mode report, and one event followed 2.11 s later. The commit message is shorter.
    https://lore.kernel.org/r/20261201012520.2314069-1-derekjohn.clark@gmail.com
    https://lore.kernel.org/r/20261201164926.12921-1-kenhou@kenhou.net
    
    v5: read the state from the MCU before each SWITCH_MODE write. In v4, when the read-back after a raced write failed, the stored state stayed the one from before the write, and the next write of the other field sent that old value back (CodeRabbit review of the OGC copy of v4: https://github.com/OpenGamingCollective/linux/pull/137#pullrequestreview-5931619122). Tested on the Claw with the race and a failed read-back forced in a test build: with v4, an M-key function write followed by a gamepad mode write set the old M-key function again; with v5, the written one stayed. The two longer comments are one line each now. The tool trailer of v4 is gone, as the current checkpatch rejects that tag; tool use is in the last paragraph.
    
    v4: if a GAMEPAD_MODE_ACK comes in during the SWITCH_MODE write, the driver now reads the state back and emits the uevent. In v3 such a report raised no event when it carried the state from before the write, and the stored state could stay wrong, so a later change by the MCU could go unreported as well (Sashiko review: https://lore.kernel.org/r/sashiko-outbox-215202@kernel.org). Tested on the Claw with the report forced into the write: with v3, no event in 2 of 2 runs; with v4, an event in 4 of 4.
    v6: https://lore.kernel.org/r/20261214020148.29140-1-green.koala2979@fastmail.com
    v5: https://lore.kernel.org/r/20261117132448.57489-1-green.koala2979@fastmail.com
    v4: https://lore.kernel.org/r/20261115142110.65521-1-green.koala2979@fastmail.com
    v3: https://lore.kernel.org/r/20261115032314.7094-1-green.koala2979@fastmail.com
    v2: https://lore.kernel.org/r/20261114221440.12580-1-green.koala2979@fastmail.com
    
    Claude Code (claude-opus-5-5, effort xhigh) wrote v1 to v5 and the changelog, applied the changes from the v5 review, rebased v7 and ran the tests on the Claw.

 drivers/hid/hid-msi.c | 88 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 86 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 13c9afa..308ccf5 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -378,6 +378,9 @@ struct claw_drvdata {
 	/* Gamepad Variables */
 	enum claw_mkeys_function_index mkeys_function;
 	enum claw_gamepad_mode_index gamepad_mode;
+	struct delayed_work mode_event; /* uevent when the MCU changes the mode */
+	bool mode_event_owed; /* Change owed to userspace, guarded by mode_lock */
+	unsigned int mode_reports; /* Mode reports stored, guarded by mode_lock */
 	u8 m1_codes[CLAW_KEYS_MAX];
 	u8 m2_codes[CLAW_KEYS_MAX];
 	u8 rumble_intensity_right;
@@ -421,19 +424,57 @@ static int get_endpoint_address(struct hid_device *hdev)
 	return -ENODEV;
 }
 
+static void claw_mode_event_fn(struct work_struct *work)
+{
+	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
+	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, mode_event);
+
+	/* The timer can also run out on reports that changed nothing. */
+	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
+		if (!drvdata->mode_event_owed)
+			return;
+		drvdata->mode_event_owed = false;
+	}
+
+	kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
+}
+
+static void claw_queue_mode_event(struct claw_drvdata *drvdata)
+{
+	guard(spinlock_irqsave)(&drvdata->registration_lock);
+	/* Pairs with smp_store_release from cfg_setup_fn and claw_remove */
+	if (smp_load_acquire(&drvdata->gp_registered))
+		mod_delayed_work(system_dfl_wq, &drvdata->mode_event,
+				 msecs_to_jiffies(2100));
+}
+
 static int claw_gamepad_mode_event(struct claw_drvdata *drvdata,
 				   struct claw_command_report *cmd_rep)
 {
+	bool changed;
+
 	if (cmd_rep->data[0] >= ARRAY_SIZE(claw_gamepad_mode_text) ||
 	    !claw_gamepad_mode_text[cmd_rep->data[0]] ||
 	    cmd_rep->data[1] >= ARRAY_SIZE(claw_mkeys_function_text))
 		return -EINVAL;
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
+		changed = drvdata->gamepad_mode != cmd_rep->data[0] ||
+			  drvdata->mkeys_function != cmd_rep->data[1];
 		drvdata->gamepad_mode = cmd_rep->data[0];
 		drvdata->mkeys_function = cmd_rep->data[1];
+		drvdata->mode_reports++;
+		if (changed && drvdata->waiting_cmd != CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE)
+			drvdata->mode_event_owed = true;
 	}
 
+	/* The MCU also changes the state by itself, e.g. on View+LB. Any report
+	 * it sends on its own pushes the event back. The caller holds cmd_lock
+	 * for the waiting_cmd read.
+	 */
+	if (drvdata->waiting_cmd != CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE)
+		claw_queue_mode_event(drvdata);
+
 	return 0;
 }
 
@@ -944,15 +985,27 @@ static int claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field, u8 val)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	unsigned int reports;
+	bool raced;
 	u8 data[2];
+	int ret;
 
 	guard(mutex)(&drvdata->cfg_mutex);
 
+	/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
+	ret = __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE, NULL, 0, 25);
+	if (ret)
+		return ret;
+
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
 		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
 		if (smp_load_acquire(&drvdata->resync))
 			return -EAGAIN;
 
+		reports = drvdata->mode_reports;
 		switch (field) {
 		case CLAW_FIELD_GAMEPAD_MODE:
 			data[0] = val;
@@ -965,8 +1018,35 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 		}
 	}
 
-	return __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SWITCH_MODE, data,
-				       ARRAY_SIZE(data), 0);
+	ret = __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SWITCH_MODE, data,
+				      ARRAY_SIZE(data), 0);
+	if (ret)
+		return ret;
+
+	/* The driver's own change is no change to report */
+	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
+		raced = drvdata->mode_reports != reports;
+		if (!raced) {
+			drvdata->gamepad_mode = data[0];
+			drvdata->mkeys_function = data[1];
+		}
+	}
+
+	/* A report during the transfer can be older or newer than the write */
+	if (raced) {
+		ret = __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
+					      NULL, 0, 25);
+		if (ret)
+			dev_dbg(&hdev->dev,
+				"Failed to re-read the mode after a raced write: %d\n", ret);
+
+		scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
+			drvdata->mode_event_owed = true;
+
+		claw_queue_mode_event(drvdata);
+	}
+
+	return 0;
 }
 
 static ssize_t gamepad_mode_store(struct device *dev, struct device_attribute *attr,
@@ -2465,6 +2545,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 	INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
 	INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
 	INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
+	INIT_DELAYED_WORK(&drvdata->mode_event, &claw_mode_event_fn);
 
 	/* For control interface: open the HID transport for sending commands. */
 	ret = hid_hw_open(hdev);
@@ -2548,6 +2629,9 @@ static void claw_remove(struct hid_device *hdev)
 	if (commit_registered)
 		device_remove_group(&hdev->dev, &claw_commit_attr_group);
 
+	/* gp_registered is false now, so no new mode event can be queued */
+	cancel_delayed_work_sync(&drvdata->mode_event);
+
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-- 
2.56.1

