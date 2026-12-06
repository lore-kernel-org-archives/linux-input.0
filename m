Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796599187;
	b=KOShzYQov2fBni4eN7wwMcRqOOicAEJRqwVr2JUR0aMwD5qKa4h3nBvxphaxw7I9I+pp
	 p/vMVmXDbjUMdG0kTeSjp9I05sX8MC7XikPhWhvotEw4SD4cOZrQhQUWCrVVoO6SdJUM6
	 Grvet0hNMXP9Qh+iSAvRhlALCxfmgwLJIVgLj9m4ELA8/DoTaNt2n/dAFvM+VFgsvjFAU
	 Q1tP3HXUBvhTpzim+NjuTxQV4SAspjz0e/Mr4KfrW9SuPOVWUqMWa45AyOODfn4l2RXrw
	 1+4074xBKeBAR4N8UoUJthQU6sOdp4mXXE0xsC7EzCgcLUw4DFBfDXNb3eBxxcylmyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599187;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kVx8LF+AB9VaW76a4g152B6VAJJBW7ymR5w8cE7SAI4=;
	b=hau+gv3i/+ajDl6viFFT4gjk97ARbZ3yf71ialpeb3thzZo6OuyFR0lxBW17xQSrVHTk
	 Nx/iL9Jhc02usyMzxrhkEsX9FxIg0hXXjA27eB8fmpUsxJZPNKc8+h2rdSPd9o20OoKKA
	 ssJLMvllOm1Kf+eCI8x0m3bfYy9tyLpvu0IzNt9V6vtp4uOXFRtJ5Xzsj5CvU2vN1uAVo
	 GPvOjFqvK4hzyMYfsldT/MAz5biru3vR9jvhwQREdivfGAW2MPE6uapdX2bXpiE4XU2PJ
	 AETa/l8dSrktRDalMfg3aLRN82NV2Jza2CMfIONjdHUqETQrMiCcmK0WJhhZqAuYxww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQEpnlyR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC5F606A330;
	Sun,  6 Dec 2026 23:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQEpnlyR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796599187;
	b=PfLZRqcDgwRbz1fZilwWOXO5Tjg4B/dGu5VZQTgsKAx8N30xfftnYdVeC0meB9JViULp
	 aIzt1SOxV6g7Lj+nJNojQnhKNIRr4mx6G2Jh7vQ5Gh8BmDILoEkFLYEKs2gdVfQzmjjk1
	 hgqCdJbPmbUFNSMi88v21fZMuWVcD+NTpxuh8XOGK4O5VTtKq/hLT262rpKS1tMAGsmr8
	 LlZrfVq1K7NLCdF3mCD6Apc3QytNvv9ZdmjGPF9mgwyBgYJjgdOocdAXXKxkxyW474cwO
	 IYsjShH2ReimaXq4qbh6jF81ZlOiU2ZIT6cyGH88+x4E8yj/FC+cPstE/YYb8mo9+8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796599187;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kVx8LF+AB9VaW76a4g152B6VAJJBW7ymR5w8cE7SAI4=;
	b=FJPcLL+E3evuoojC4SpoYJX5UuhHZ0r/aIDu4mtf9iNI4dydx4jOk0Pu7aj4BB8df9x/
	 gzCo+ATrNG3vZfvGjfdonoROVrxLostQ0r5PYG/AgQGcpN9612Hrm3rNWYDzJhK8CYuCo
	 d+9BSqYrkDJZ/MX61n9gHV/nYqr3jn/ltQVceVND9Rs0KoT+lhxt+Rt0oYD8z8aBIL9Qq
	 zT3kN1jn+ZlsDFnIvw+JAGBV0DR/i2lrCT3LHJwotI2aF17O4CwijpK9dczss2sqC2cEE
	 rST6J+WZ+H0fM6XXSobVrlGuOaW7QHNQBp+NJwuFh7cRcDcOB3jD6ARNhRCabBdTaug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1EE61F00A07;
	Sun,  6 Dec 2026 23:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796599187;
	bh=kVx8LF+AB9VaW76a4g152B6VAJJBW7ymR5w8cE7SAI4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QQEpnlyRGV/jO6EptBRg/SLFGk0tMEXd6ma6O3gU4maWFL4Olxqw9eG/9rnOWwAaR
	 CL5BQH95a61aKpItOzVE2uo4DWKX3uc6jGojVsppid28bNM/k/SM+kWtCJlLoG0M4b
	 Fsgg1RDqLvu7AwaOcEuKjn+weF/VJZns04ovNE3I7VXe4eyRiy1ToIiP7PUBoQQOd/
	 NuLwVBSTeirbrDZXS4XJEvUe3LzwB7yeKlTKSm0syRDyMfAO+EtgHeVcZz/+W1Mc6Q
	 1DdQTZ5WQEDL8OE1MUyNj/8O5X7tgsyFhC/VFNRcKHWV4FPcarK2do7NlLDuUOeoPZ
	 RlMuOrEym+WQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2CFBF509C0;
	Sun,  6 Dec 2026 23:19:46 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Date: Mon, 07 Dec 2026 00:19:42 +0100
Subject: [PATCH 1/2] Input: mt - give a position to the nearest of several
 matching slots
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
Message-Id: <20261207-upstream-input-mt-assign-slots-v1-1-00bda65d2e0b@tsv-stahl-riesa.de>
References: <20261207-upstream-input-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de>
In-Reply-To: <20261207-upstream-input-mt-assign-slots-v1-0-00bda65d2e0b@tsv-stahl-riesa.de>
To: Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796599185; l=3358;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=RDDuQFDfc1v8T414XDbp/vB3HF/ur2PP4mcvsjpRjnQ=;
 b=rPaizlQgqQ5X6bd/QPC6orRsorf3E5fLp6ked23MtfpOXqJsVMleSSlO3ugtNz53g8iKMjYFl
 JL2WWFV+1tEAaP0wAlZ/9DJVjAyUIQDHQJ3zSXOXJf3BzkKzVnSxDC6
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de
Content-Transfer-Encoding: 7bit

From: Patrick Fischer <admin@tsv-stahl-riesa.de>

input_mt_assign_slots() reduces the distance matrix and then lets
input_mt_set_slots() hand each position to the active slots whose
reduced entry is negative. Since commit 73e8a8e777d8 ("Input: MT - make
slot assignment work for overcovered solutions") a slot takes at most
one position, but nothing stops several slots from taking the same
position: each of them overwrites slots[j], so the position ends up in
the last matching slot, not in the nearest one.

This happens with a finite dmax as soon as one position lies within
dmax of two active slots. With a single position the second pass of
find_reduced_matrix() works on one-element columns and pulls every
entry below mu to -1, so both slots match. Example with dmax = 160: a
position 2 px from slot 0 and 111 px from slot 1 is assigned to slot 1,
the contact in slot 0 is released and the finger appears to jump.

When a position already has a slot, keep the nearer of the two. If the
slot being checked loses, it goes on to its next matching position; a
slot that is displaced by a nearer one gets no other position and is
released.

The wrong assignment was found by Claude Code while comparing the
contacts of a touchscreen driver in development against its raw frames.

Fixes: 73e8a8e777d8 ("Input: MT - make slot assignment work for overcovered solutions")
Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
---
Tool use: the change and this message were drafted with Claude Code
(Anthropic) and reviewed by me.
---
 drivers/input/input-mt.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/input/input-mt.c b/drivers/input/input-mt.c
index 4fe386fa86af..0a42ba921dd5 100644
--- a/drivers/input/input-mt.c
+++ b/drivers/input/input-mt.c
@@ -421,8 +421,18 @@ static int input_mt_set_matrix(struct input_mt *mt,
 	return w - mt->red;
 }
 
+static int input_mt_dist2(const struct input_mt_slot *s,
+			  const struct input_mt_pos *p)
+{
+	int dx = input_mt_get_value(s, ABS_MT_POSITION_X) - p->x;
+	int dy = input_mt_get_value(s, ABS_MT_POSITION_Y) - p->y;
+
+	return dx * dx + dy * dy;
+}
+
 static void input_mt_set_slots(struct input_mt *mt,
-			       int *slots, int num_pos)
+			       int *slots, const struct input_mt_pos *pos,
+			       int num_pos)
 {
 	struct input_mt_slot *s;
 	int *w = mt->red, j;
@@ -435,10 +445,19 @@ static void input_mt_set_slots(struct input_mt *mt,
 			continue;
 
 		for (j = 0; j != num_pos; j++) {
-			if (w[j] < 0) {
-				slots[j] = s - mt->slots;
-				break;
-			}
+			if (w[j] >= 0)
+				continue;
+			/*
+			 * The reduction can leave more than one active slot
+			 * matching the same position. Give the position to the
+			 * nearest of them; the others are released.
+			 */
+			if (slots[j] >= 0 &&
+			    input_mt_dist2(&mt->slots[slots[j]], &pos[j]) <=
+			    input_mt_dist2(s, &pos[j]))
+				continue;
+			slots[j] = s - mt->slots;
+			break;
 		}
 
 		w += num_pos;
@@ -492,7 +511,7 @@ int input_mt_assign_slots(struct input_dev *dev, int *slots,
 
 	nrc = input_mt_set_matrix(mt, pos, num_pos, mu);
 	find_reduced_matrix(mt->red, num_pos, nrc / num_pos, nrc, mu);
-	input_mt_set_slots(mt, slots, num_pos);
+	input_mt_set_slots(mt, slots, pos, num_pos);
 
 	return 0;
 }

-- 
2.56.1


