Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213743;
	b=nIVZJo0FHp//VNZr77lMQgjsmeqMVnY9lmXMPZyFq9yKd0u9Ae8T7gEHjOMo4y51vH26
	 A8XMPee1+WAetQfcB+EjCAIp5D35mvpH56N19GdgY5KSJPuQgRVGxmcGeZfjthie0gLov
	 uB6TAN1enC0ePVjuM4MfNRVhgBOFHf/P6BwKB8FjdvyPjFE2/wNG7CIz3MzR+MDIrj2b6
	 eEoB43schkWTv1ribJbwdHvnErGidvEKqPkETcJUPbWj26M6KCMU9DmLgsFiJbtVBnmTO
	 EhKRG1dpsOSP6i54myKpUNCiB7RBNvIkt3ATfzb1YSxrqw1pu4kyr6fH8b68QpP7Rvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213743;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ys4RNtshXNktBjlMmwJ6BU5h2+vjU8PSI+OmU0RGW3M=;
	b=KYnZDhnGXSuBqFT7o2eViwtiN1zzCjeiFEUS6GegEXMftDeMchJMBYQHo+R0Et/Pg/XJ
	 awQuO6m9qeZ5cYYLcu4+rZ9YlsYAfB/jiKXpkyeVJ1jEV78z0Es3/SAcXrXNeHnBwLLI6
	 2lbAGt9OqV9OFAwcylEgCHtY0Ob/JhRgYaDBkuMklAefi7tdfnqGieUja/4EC+72pvroj
	 1/3k2eZrbTfCIsPDbvUo74UgW5qQiPJNWBblITlR+B3zSlP+6logo4hE2nUhvUNeGNTcy
	 5Z9Yp18j0ymn+LyQFbqLykUvATCKXV13Llq34qcfSmye2yGn1EO+uWJA8O0YT80+WJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=XPUR6aST;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1fXWzL7W;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B236606A32F
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 02:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B236606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=XPUR6aST;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1fXWzL7W
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 85A797A02B3
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:02:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sun, 13 Dec 2026 21:02:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797213741; x=1797300141; bh=ys4RNtshXNktBjlMmwJ6B
	U5h2+vjU8PSI+OmU0RGW3M=; b=XPUR6aSTkr2kndXy1FA+kf76kWAI2vscPfajy
	6aeI/7Dquf4tX7MTAN1K7mV5vh8SkPEHgiSP0mhONqjHf2SFlo+5B0vwSwn25GQF
	3mOiN1K6QjRlJRAK/EcaK5lhSzpHeM2yLA0wV5xL/R8bXVKHz3zOOMAzBvCPs5WO
	W/Jeye++/ix1kBEFKncW3FVGFh9Bm8a52crI02NDbKv3bfRoliWBJx+bsgg2D5ch
	Qc9JVKNUhLvox+GlfzJwGe+hq/gY11h2RqDETj7I9N85UE/vrtSOr9GdHLyl6ZNY
	ftjfiA/9wj9MDjpLJDPkInfGTwOPaDJQgA6F4iEPYNwcadnpQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797213741; x=1797300141; bh=ys4RNtshXNktBjlMmwJ6BU5h2+vjU8PSI+O
	mU0RGW3M=; b=1fXWzL7WEa+so+RPV4zmuSGQZHIGDcjOYAIvBWyhcDPxJgI/OJ3
	qai4NEdV/hglkfU9ezIe9frFyrrS6pTXU7Hvgnu65IjcMsKqSIXzsek3ZPU2fYpu
	IYY31SYuRvBv4K2k03yOsqA/mWOAMUcn9527WSsHw06kw0qkTqA9hedrszxfbYA5
	jbpPcwC7utQoa96VNCVFvfiGmp7LEjJHhO8ZIXigF0K0ZkoKDCYucOufiXBhiXpn
	I1WRSC3KhUw/HnQFkb1y9qP6xPH6ttWVQFb6yr0z+92Stby6K2UC5dUSSzS0ekOi
	/5jCfgt/GOHgtnDIGDzoTv5TsvT3b9l3WbA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797213741; d=fastmail.com;
	mf=PGdyZWVuLmtvYWxhMjk3OUBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWlucHV0QHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:c5cmOGVAXz+hzJOvAoQjlsbaEtlbHTS6jX6gUwUCUcSQcTU
	VRixbrA0UtqZwgq31LUM9xphhasORZwpghbSLOeBdbJpJUuQx1EhEsTWN1Y57HaP
	35bJvynqsDn0bv8iqcltkoX5QTyuLue+F3PcN4TFvWxnhWof6/2kbJVKMUekqbBJ
	zyVnr993t3b7Uzjby4mrW+9v53MMMSi/DSbGCNURlSeOr8D2ttEdXZV1mQL5ef/z
	zshYjApXiDKBDWYQGWB7+wldjMoRgXNiY4TzMMITGiGTX0O/aLlTtV8QiQPkNEJG
	JV80/cixUh0IZ/Yj+zwENNYrkPyE14dZVB0pnGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:TeyrTzWs9cOlbdabLsIWE8wxryYvsl51U8NtRSrSWGs=:NuU4aj7cJnVepXdm0e4vnmLYdGUEQQZ9TaCaLjTU15w=;
X-ME-Sender: <xms:LU4fa4uvJInBpJDbtLj0Tc6Gm_EhpctHAqyuOezKaiNmat2QsqFOJg>
    <xme:LU4fa2IOKUcrIsIMZRgk7XXka2sWARcdVk20atGvzEmdvBj9H2TYmN265wwtFhvtd
    79sy3V4L_vxAgWV6SSVsh61aybF_lJ1k2SQScRH5GCrPwkw-31f1md6>
X-ME-Received: <xmr:LU4fax8AdLUZtADjN7Eb7SQO6RysUu4d1fFziox1HQVjCx7ViV_qgomujdxt15YL1D-FFWIo0vNgZ1lBcXse9wKvLmCp58X34w>
X-ME-Proxy-Cause: dmFkZTGUWl4begdA1c6Ue9BuV8bnKH4d13pYXG3fMncotZ5hJ21zB9G7H/kvgd+nhSlgHv
    VhTjzP0m8LYBY0usNVJVVdbEPOWhAdNhonGOybiKbpT+ingpkhwTI8ca4Kc4GGrPEae6g3
    soeQQNR4EFQrVxA71MYi1EoyDseX84rJcMbTeToyUrGP9I1Hx0ruGdYgxIo1gCzAPrpSew
    fC14GJ2W9PDiMe177C2MkUHz3lToll3Q6Y5wNPkCN1vJMCodOYyQIvaBzxUO8npRhresOd
    ZCPhlSk2r5rw3K0aLGkkDh6kLCGMTzdzBVmI3K6YPL7Be5YLTPm4USnOAZaPBBDdweLYZ2
    Lzvnc2WXP4w6Kl3KHlUqf6Mdc7rspquNbDQdaxWN1mj9b0oIcmcci+pjvc8bAWqCLB+2F5
    d/8QoMXzhUHRnlsj5RGeyMsi6jXYUHsJD/DbttuUFbAG9dwA6lKOCQytYEYw/5VDSOi48I
    DS7ZbSwTRy3bVZvVaNIGz6t+POdxXMrIbPUA8RMq3lrkA9rjjuN2rZ59AiTzFtwatkT03z
    AxunAITFFZ3qerSd3rbiox/8gFPdEoqZ4Y2Pu1abAlJxWjWJK4OqTHTAaxxr40U7PUMYl0
    P9pOKmKUb3Pe45IBn7UIZ2x8RS9HefoefnTahj/+dNk1hZscoLq3GdryDZ6A
X-ME-Proxy: <xmx:LU4fa_xGYcuLPaxhCky6PM1f94jyt0Y7L8CaKkls_j0f-Bod2QF6BA>
    <xmx:LU4fa-78W2qH1oP5aPPL6uwFey6tou3EruO5AeIvNE3tyjMtXnpiEg>
    <xmx:LU4fa2-AOQz2O7vwrUob96IzrJuISZroS7PBsbyXhJbxnTMTlFtzLw>
    <xmx:LU4fazonwBnbXt6urCwXvo6_7ij9pV6VJlnfsfjwSQkfCPAyDsnViw>
    <xmx:LU4fa_MIwj4qrh5iZfyoeV0DhsHvdbRmIMVeTiilc-pLrOgMF4iS4J58>
Feedback-ID: ib51446d9:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 21:02:20 -0500 (EST)
From: Ana Veto <green.koala2979@fastmail.com>
To: derekjohn.clark@gmail.com,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Ana Veto <green.koala2979@fastmail.com>,
	Kenhou Iijima <kenhou@kenhou.net>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] HID: hid-msi: Send a uevent when the MCU changes the mode by itself
Date: Mon, 14 Dec 2026 02:01:48 +0000
Message-ID: <20261214020148.29140-1-green.koala2979@fastmail.com>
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
    Based on hid.git for-next with the series "MSI Claw suspend, resume and ROM commit fixes" (v3) and "HID: hid-msi: Guard against delayed 0x06 MCU ACKs" (v6) applied, in this order. This patch depends on the second patch: without it, a second ACK of SWITCH_MODE can complete the read-back after a raced write before the MCU's answer.
    https://lore.kernel.org/r/20261211030844.1379480-1-derekjohn.clark@gmail.com
    https://lore.kernel.org/r/20261211082859.97967-1-kenhou@kenhou.net
    
    v6: emit the event once, 2.1 s after the last report that the MCU sent by itself, as Derek J. Clark proposed in the v5 review. In v5, each report of a held View+LB raised an event, and the rules acted while the keys were still held. A failed read-back after a raced write is logged at debug level. A change that only the answer to the driver's own read shows (at probe or on a read of the attributes) raises no event now, as Kenhou Iijima proposed (in v5, one at once): in the test, no event came after such a read or after the next report of the MCU, which changed nothing. With the race forced in a test build, the read-back got the MCU's mode report, and one event followed 2.11 s later. The commit message is shorter.
    https://lore.kernel.org/r/20261201012520.2314069-1-derekjohn.clark@gmail.com
    https://lore.kernel.org/r/20261201164926.12921-1-kenhou@kenhou.net
    
    v5: read the state from the MCU before each SWITCH_MODE write. In v4, when the read-back after a raced write failed, the stored state stayed the one from before the write, and the next write of the other field sent that old value back (CodeRabbit review of the OGC copy of v4: https://github.com/OpenGamingCollective/linux/pull/137#pullrequestreview-5931619122). Tested on the Claw with the race and a failed read-back forced in a test build: with v4, an M-key function write followed by a gamepad mode write set the old M-key function again; with v5, the written one stayed. The two longer comments are one line each now. The tool trailer of v4 is gone, as the current checkpatch rejects that tag; tool use is in the last paragraph.
    
    v4: if a GAMEPAD_MODE_ACK comes in during the SWITCH_MODE write, the driver now reads the state back and emits the uevent. In v3 such a report raised no event when it carried the state from before the write, and the stored state could stay wrong, so a later change by the MCU could go unreported as well (Sashiko review: https://lore.kernel.org/r/sashiko-outbox-215202@kernel.org). Tested on the Claw with the report forced into the write: with v3, no event in 2 of 2 runs; with v4, an event in 4 of 4.
    v5: https://lore.kernel.org/r/20261117132448.57489-1-green.koala2979@fastmail.com
    v4: https://lore.kernel.org/r/20261115142110.65521-1-green.koala2979@fastmail.com
    v3: https://lore.kernel.org/r/20261115032314.7094-1-green.koala2979@fastmail.com
    v2: https://lore.kernel.org/r/20261114221440.12580-1-green.koala2979@fastmail.com
    
    Claude Code (claude-opus-5-5, effort xhigh) wrote v1 to v5 and the changelog, applied the changes from the v5 review and ran the tests on the Claw.

 drivers/hid/hid-msi.c | 84 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 82 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 5bd2a86..bed6c86 100644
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
@@ -419,19 +422,57 @@ static int get_endpoint_address(struct hid_device *hdev)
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
 
@@ -938,7 +979,10 @@ static int claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field, u8 val)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	unsigned int reports;
+	bool raced;
 	u8 data[2];
+	int ret;
 
 	/* Pairs with smp_store_release in cfg_setup_fn */
 	if (smp_load_acquire(&drvdata->resync))
@@ -946,7 +990,12 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 
 	guard(mutex)(&drvdata->cfg_mutex);
 
+	ret = __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE, NULL, 0, 25);
+	if (ret)
+		return ret;
+
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
+		reports = drvdata->mode_reports;
 		switch (field) {
 		case CLAW_FIELD_GAMEPAD_MODE:
 			data[0] = val;
@@ -959,8 +1008,35 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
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
@@ -2368,6 +2444,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 	INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
 	INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
 	INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
+	INIT_DELAYED_WORK(&drvdata->mode_event, &claw_mode_event_fn);
 
 	/* For control interface: open the HID transport for sending commands. */
 	ret = hid_hw_open(hdev);
@@ -2443,6 +2520,9 @@ static void claw_remove(struct hid_device *hdev)
 		smp_store_release(&drvdata->rgb_registered, false);
 	}
 
+	/* gp_registered is false now, so no new mode event can be queued */
+	cancel_delayed_work_sync(&drvdata->mode_event);
+
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-- 
2.56.1

