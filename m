Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599187;
	b=shhPJxkD/1tF9RJVHLIS9DhANCBjlZqamP2fDrYVZKWBBb3sPX1uXyd3kGo3H14JU8XK
	 Y6F6Or3w7e/3od7iAM87TbeUI/MEkRNNwdmkMKFye1PvhD1DvN/l8TfWxBvBtG9DES4Z8
	 cBhgpF6p0t+tbC3PGC4Mqd57REYSULRtPnN74htR6ruAe3JT86lmfyKJmah5aaxPZ96uz
	 TM+rF1bSXRLGcDNA3Dx9yzdNvwnWa8NZZtvAuv8JwI48sbTyTDeF5dOyHNl7xotZb3hn7
	 T9IMzIPbpKLLYhyMmaS3WtNDYk+1pxHR84EXCzfbm6ZmNpVoeXXvVedj9cjskZcBB8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599187;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ykZeikVBGBVEgk54ZU44mCe/xaDmkHN6uQdxo7431p8=;
	b=UzPpNoOT0tXIleie+Q9bW8vLJYlhNUbWPVPycWcViJUiEPWIFkEo70kxZSLHt9kNtyMA
	 VRGzSSjTVbME2FHkN/51DMQso8UEuuMqFmDntRPLLGfo0f8IGeAvQul+7NOiJVHnD2Nlf
	 5IJreSf1nVK3/tW/vRrf2KP581/8O3Ou1UNxwKdG4YWnlihp3QZT1W9kybRJmJSyJruhG
	 vkYHsHQFZFJk8xNLVvqDFNJnVmslH1trSBTlZ86Huw0HS92aDx9qlgEVubUrv/u6d8EQL
	 Ip98VEw+LDvUsiLk4N8utq34XVSzqpKtdpARU7SRcZZCntmq2CK40WabErpqTH1SkTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci75UeZ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC40606A32F;
	Sun,  6 Dec 2026 23:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ci75UeZ3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796599187;
	b=wpVyNE92BFTzTUdVR5iIuSoOWmu+2tPxtRlHmSgySB8wciiA+3vWiLHpYx7oMX/8+u/M
	 KQx/n9y/krQyd3O+NbI0rOpV0lp5rtW7EQlhWbOJjEu5hsd9YhoiI4pF7EFyzAlRk38BS
	 4gXaUeL3Fkfk+qZMqnL7Ki3hkb94Gst9KSor6dgC2s6Cxl1Bt9kzAbDd64UGIP9MMHYmc
	 nDbiDNnqFDs7ERVSYMu51h6Vav6A8JMrd3TLQ8gTv6vZQTtuWblcZPMrsC4EtxcSzsAr5
	 npnzIDjSD9v4IWKMsCrbRe2e2J0AMjHcxp45LEhVHvNaqHg305BaCX2cyrPgwt6bcNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796599187;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ykZeikVBGBVEgk54ZU44mCe/xaDmkHN6uQdxo7431p8=;
	b=dYJVk1pHpAgGCIPPCJ9zTBDl1YPZcWa28k1oisds8Ar3fxbxxVw78LAEBs07IrVY6F0r
	 oZNfl2IVf+kGJ2ojIRet99Gf1EWVs9zTNv4fvA56cKTjvItMbIJ20jt/x6HjF7lCdEodF
	 ruSk57sBsJjJP1Ji/tciVfqsgE9K1QCTIfjTT1cN+TRDivarDEExKrBSdS51isjZ8rWVy
	 F9Q+jvMzHGMQGalmPW9FlSfMiW0yWUhFim9tt2nKcOBtClLuPjKp+jGggqFcfBfqc9xWC
	 tOimYfxEWWPSG/y+3YDVz96IsCbDf84iXpp2MJPxGxcWlPyGJNJ40DuwqSpgNNgX1Ew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD98F1F0092B;
	Sun,  6 Dec 2026 23:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599187;
	bh=ykZeikVBGBVEgk54ZU44mCe/xaDmkHN6uQdxo7431p8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ci75UeZ3iyg4/mSJIFHR0b+HVYvNqxPecHHiLXQaVcjbUvnCUT1ur6/pjuQxmUtkj
	 pZBsC3WHPDqhinoWDiR8DB0Rec1DQeQo4rleR7pufvyezrAF5jPhFeHzz7bEy0XEmc
	 pdhf3bjRa9bBZffZb3o3ETA/st2NmkAg3lYIqatzLbX2mAdJQ96Zc+WKzKP/H76Trb
	 RtLu6vAG+EYXo7X2sK4aJzs6/6FOjXwJ3SyLYnYalFp54SD645VTLa0DAHabActMHb
	 7V+lqa5wzLI6l2ArnVChrggsZPnhdOdROk4u2nRXjUPfiB8FdcrLghCfpXxdQZEab+
	 yVq8JT1BTB9ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A69C509CE;
	Sun,  6 Dec 2026 23:19:46 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Date: Mon, 07 Dec 2026 00:19:43 +0100
Subject: [PATCH 2/2] Input: tests - add input_mt_assign_slots() tests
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
Message-Id: <20261207-upstream-input-mt-assign-slots-v1-2-00bda65d2e0b@tsv-stahl-riesa.de>
References: <20261207-upstream-input-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de>
In-Reply-To: <20261207-upstream-input-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de>
To: Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796599185; l=4548;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=Qkaccy46hRqtYiknnFwqYmqQcUtTFXrHysOS9EiqT8o=;
 b=EEhJl7KysEHKfnMw1iM3m4vjgWcMN/6T/IQx3JbhTNg1o5QXrIvzRAVFGKJLsLo5MN4QtXZo9
 IT+NdR33nOFBDelyDk395BHlFBHja5iaTygutTeHL0/d8OUcImdwH3q
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de
Content-Transfer-Encoding: 7bit

From: Patrick Fischer <admin@tsv-stahl-riesa.de>

Add a KUnit suite "input_mt" for the in-kernel slot assignment:

- one position within dmax of two active slots goes to the nearer slot,
  with the nearer slot first and second in the slot array;
- two positions near two active slots keep their slots.

Without the previous commit the first case assigns the position to
slot 1 although slot 0 is nearer.

Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
---
Tool use: the tests and this message were drafted with Claude Code
(Anthropic) and reviewed by me.
---
 drivers/input/tests/input_test.c | 102 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 101 insertions(+), 1 deletion(-)

diff --git a/drivers/input/tests/input_test.c b/drivers/input/tests/input_test.c
index b8c8f04c041b..98e951248eba 100644
--- a/drivers/input/tests/input_test.c
+++ b/drivers/input/tests/input_test.c
@@ -7,6 +7,7 @@
 
 #include <linux/delay.h>
 #include <linux/input.h>
+#include <linux/input/mt.h>
 
 #include <kunit/device.h>
 #include <kunit/test.h>
@@ -210,7 +211,106 @@ static struct kunit_suite input_test_suite = {
 	.test_cases = input_tests,
 };
 
-kunit_test_suite(input_test_suite);
+static void input_test_mt_release(void *input_dev)
+{
+	input_unregister_device(input_dev);
+}
+
+/* A registered device with two tracked slots on a 1024 x 1024 surface */
+static struct input_dev *input_test_mt_device(struct kunit *test)
+{
+	struct input_dev *input_dev;
+	int ret;
+
+	input_dev = input_allocate_device();
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, input_dev);
+
+	input_dev->name = "Test MT device";
+	input_dev->id.bustype = BUS_VIRTUAL;
+	input_set_abs_params(input_dev, ABS_MT_POSITION_X, 0, 1023, 0, 0);
+	input_set_abs_params(input_dev, ABS_MT_POSITION_Y, 0, 1023, 0, 0);
+
+	ret = input_mt_init_slots(input_dev, 2, INPUT_MT_DIRECT | INPUT_MT_TRACK);
+	if (ret) {
+		input_free_device(input_dev);
+		KUNIT_FAIL_AND_ABORT(test, "MT init failed: %d", ret);
+	}
+
+	ret = input_register_device(input_dev);
+	if (ret) {
+		input_free_device(input_dev);
+		KUNIT_FAIL_AND_ABORT(test, "Register device failed: %d", ret);
+	}
+
+	ret = kunit_add_action_or_reset(test, input_test_mt_release, input_dev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	return input_dev;
+}
+
+static void input_test_mt_contact(struct input_dev *input_dev, int slot,
+				  int x, int y)
+{
+	input_mt_slot(input_dev, slot);
+	input_mt_report_slot_state(input_dev, MT_TOOL_FINGER, true);
+	input_report_abs(input_dev, ABS_MT_POSITION_X, x);
+	input_report_abs(input_dev, ABS_MT_POSITION_Y, y);
+}
+
+/*
+ * One position, two active slots within dmax of it: the position goes to
+ * the nearer slot, whichever comes first in the slot array.
+ */
+static void input_test_mt_assign_nearest(struct kunit *test)
+{
+	static const int near[] = { 0, 1 };
+	struct input_mt_pos pos = { .x = 102, .y = 101 };
+
+	for (int i = 0; i < ARRAY_SIZE(near); i++) {
+		struct input_dev *input_dev = input_test_mt_device(test);
+		int slot = -1;
+
+		input_test_mt_contact(input_dev, near[i], 100, 100);
+		input_test_mt_contact(input_dev, 1 - near[i], 180, 180);
+		input_sync(input_dev);
+
+		KUNIT_EXPECT_EQ(test, input_mt_assign_slots(input_dev, &slot,
+							    &pos, 1, 160), 0);
+		KUNIT_EXPECT_EQ_MSG(test, slot, near[i],
+				    "nearer slot %d, assigned %d", near[i], slot);
+	}
+}
+
+/* Two positions, each near one of two active slots: each keeps its slot */
+static void input_test_mt_assign_pairs(struct kunit *test)
+{
+	struct input_dev *input_dev = input_test_mt_device(test);
+	struct input_mt_pos pos[] = { { .x = 503, .y = 498 },
+				      { .x = 102, .y = 101 } };
+	int slots[2] = { -1, -1 };
+
+	input_test_mt_contact(input_dev, 0, 100, 100);
+	input_test_mt_contact(input_dev, 1, 500, 500);
+	input_sync(input_dev);
+
+	KUNIT_EXPECT_EQ(test, input_mt_assign_slots(input_dev, slots, pos,
+						    ARRAY_SIZE(pos), 160), 0);
+	KUNIT_EXPECT_EQ(test, slots[0], 1);
+	KUNIT_EXPECT_EQ(test, slots[1], 0);
+}
+
+static struct kunit_case input_mt_tests[] = {
+	KUNIT_CASE(input_test_mt_assign_nearest),
+	KUNIT_CASE(input_test_mt_assign_pairs),
+	{ /* sentinel */ }
+};
+
+static struct kunit_suite input_mt_test_suite = {
+	.name = "input_mt",
+	.test_cases = input_mt_tests,
+};
+
+kunit_test_suites(&input_test_suite, &input_mt_test_suite);
 
 MODULE_AUTHOR("Javier Martinez Canillas <javierm@redhat.com>");
 MODULE_DESCRIPTION("KUnit test for the input core");

-- 
2.56.1


