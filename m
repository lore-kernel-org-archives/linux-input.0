Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798132581;
	b=km6VM7VDXKStgx/ZdvGUUx0aoULdJzXhVK1sistV386LPz6R7JlRrQfM4ui7kl70nJ/2
	 4fc90jnTTCXycLn6hCFN1RFTH7ORp+sLNmk3QlvjnFXtAt8UQx3WvSYf1/wCW+CJqmSf3
	 PRKpBAQuC2ueIIgqnoNClej67y3rZGGNl2L+gMFlnecVPNO5LqvBz+ojF/DVUvuTN0zjG
	 fYMYtghnCGu9et5DNBK7nVioYylcSKLaYdXLL0Q4W1zVmnELVc8R7O5fDAX6N4RskrbKt
	 hyzj+dSmjwyLbrpgGUE9RUWuAlAEUQOVmrtL7pTNcdAdSar+hcLV7bjPdayqEA0a7Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tx1q1bNnhoIEyk6evuZ0GJn6XxTgc5zvEJpncVpRzw8=;
	b=hsrIV7XQG4NBF5eKXxtYnW+5J+LR8fdBZ+F7uShSAPnsVzp4Z6cHVtXlnecpxzcEwWj5
	 uSee0n3s29yc89qEV9lh8Iy4evN9Vs/ITmtICFmgJWExRfTwcfDl59d6YOZ0ueAF1HrKn
	 NW6XZu3+3T/Jvw+JL4mR0i1AqWqChtK7QT/kF3ouFcsMkrsc1mp5BBAOvmdFazvqAsCVt
	 YD6sPwWv72K1EoKJbAcHcKIQDRZK7CbmSpRfMugIrd8BcDjaCSjSqtcJmirH6Zjh/P8FH
	 EyAmRvd4QsmiQbBT/ItsrWGQUQXkStsmCb9ayHeutacTYLLjp7rXg0Tjxq1AyTlqBXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHTxLNae;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F29C606A33B;
	Thu, 24 Dec 2026 17:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHTxLNae
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798132581;
	b=PJChOumAAEfgvvz4IEyHMrwcOXlSLGYPBOlak0JHUpOsSNcLUiUji5IZc0UZ4Zg0NTPA
	 guZZLnGs/sp/rMBBmbS75zDTJPl2Z3A3mkRIdrReU4lUu3qRAyxiLhxYdclSdCbfELZ1y
	 RVFplM7vwlJwl+7lOA83XwmV1fKs36U0nmaJaEy8MpZvIlRrD3eDsjI2mowFZKAzmfMD1
	 ShImrUu+wgpbmE/OiTqS3/XqfuRW3ODvdZ7cIF5DBL8th1kEMKMlTekBLw4IhWWpGraCS
	 iALI18W25XtG+2f6If7t90d5tsUdD6XtSGACQ4sLaiCNuEJyCPdBt7GT0n5SpJGuG9Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798132581;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tx1q1bNnhoIEyk6evuZ0GJn6XxTgc5zvEJpncVpRzw8=;
	b=coKerJiI7lV3D4mHlpINUoxm7YAE28Qxa0lJp63/ayzH0nA2ufrRt3+vk//++Hf5Qwxu
	 NYxT8ZkRcEIcXqTAtRumzPaqerox9W+j1jTdMM+3OkptvCPE3NJH61mQk2AFubH/1NB84
	 lFR373l+Gj0QGJCT6E4eJ/wTYgUYzEUmbSQ+j0TNI6uWAvhI+HkY3MGWTa/HBGhKS/msN
	 OuZCqdQwOZ7LKwnI59R2vDEwnKBL59Do7zVx4nzBxieD/yysdbS0YkrI7E7CTx22tBImw
	 LpSmmoz9u4/nlXxJQ9zPkB4rnyLLrvKKvKsRfntrTHAxohGMaAaolRvF4BoABxE7utA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC4F61F000D9;
	Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132581;
	bh=tx1q1bNnhoIEyk6evuZ0GJn6XxTgc5zvEJpncVpRzw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mHTxLNaeT2yi7BUgrxrTUmMGZd/iumsEnjJXgp+2pb56YSd4s8eJMxk7p65pxZg0a
	 whXaCNMv0/3LU+ALCHfyYcFTlKUcpb2syBrM1F4fgrK+OBqkxML3Q5wm7Yj3zexeqD
	 oCKu/xzlpGjVPTEi5CKiQtcuFQni1f/ZCce3GS7u1vDW9OCKt2kP7Rz3MzbxzccSTF
	 R3pGV69E95CtBK1XNFgZSQZ2vpTfgGJoSJZOadDFgoZHDDs18S8oHRoDef/iH1372J
	 N31dMJzaanwKQ8JXc8xpY2Dcy9s8TCHIa77PHvUzFzOdjUgQjNhNe45YFl9CfJq9A+
	 VHdG8FV5Qsm2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BEF95762E;
	Thu, 24 Dec 2026 17:16:19 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Thu, 24 Dec 2026 18:16:16 +0100
Subject: [PATCH v2 2/5] Input: s6sy761 - check the multitouch axis ranges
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
Message-Id: <20261224-b4-s6sy761-fts1ba90a-v2-2-f6aa24a08f4d@dxdmail.cc>
References: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
In-Reply-To: <20261224-b4-s6sy761-fts1ba90a-v2-0-f6aa24a08f4d@dxdmail.cc>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Henrik Rydberg <rydberg@bitmath.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Andi Shyti <andi@etezian.org>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, 
 Lukas Timmermann <foss@timmermann.space>, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798132576; l=1089;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=cxZFjrb2husOo0grpCWQM/at0mE288ylXbQ1EOvV23I=;
 b=J2jOQvtCPYP4393zyQVjzVqK8zDBuT5UQgFPVdNJgXrHH00O9LFlnCre9lWPxPTtg0S79BlbR
 IosFc2/HIFRDIChIZhsqchSLnh3+gmRy1uJm/9rOdkgh1Ll87KD8ikF
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

The axis check runs before input_mt_init_slots() copies the multitouch
ranges to ABS_X and ABS_Y, so it warns on every probe. Check
ABS_MT_POSITION_X and ABS_MT_POSITION_Y instead.

Fixes: 0145a7141e59 ("Input: add support for the Samsung S6SY761 touchscreen")
Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 drivers/input/touchscreen/s6sy761.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscreen/s6sy761.c
index 650c8fd76529..3c9f877d94ff 100644
--- a/drivers/input/touchscreen/s6sy761.c
+++ b/drivers/input/touchscreen/s6sy761.c
@@ -449,8 +449,8 @@ static int s6sy761_probe(struct i2c_client *client)
 
 	touchscreen_parse_properties(sdata->input, true, &sdata->prop);
 
-	if (!input_abs_get_max(sdata->input, ABS_X) ||
-	    !input_abs_get_max(sdata->input, ABS_Y)) {
+	if (!input_abs_get_max(sdata->input, ABS_MT_POSITION_X) ||
+	    !input_abs_get_max(sdata->input, ABS_MT_POSITION_Y)) {
 		dev_warn(&client->dev, "the axis have not been set\n");
 	}
 

-- 
2.56.1


