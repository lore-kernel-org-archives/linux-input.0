Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607348;
	b=IC4umhn/BbDnBj4Vla9RhyHSiwwXJaBkfg8eOZsA9cOA41UJM7LbvwLMwiS5doFxQCuk
	 3obdMH2cj5AyQY73cjVuZHAgYC2F0dA69CHhVKuOW6gCu6X5qv73C7cdNuPG1q7fOj4DJ
	 GuXTrO3/G6wha0RI3ZpK7oEkz3ESHkAmk4Z+0sRCgLr9L1jyqGcEa5U9z8xfnsf/eqWYh
	 dQLN4ZX8DUJ2f5NRbtwcl40C+CQ8GcIOW/HoweakuyY8dTBHWeTgxW8SinusQ5OCVHm+G
	 nhtj5zmZF5osL+nLat/dq61VATj4G1LLjJJ/Y1oewC0S72J3iFMSUAReFIK06RvMc9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607348;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i1AVAbnLNPYFAjzmsUpMs7RTanB7mIzu7WDaK943tmw=;
	b=MYTl4Et/PL/IvqaThVrB6z/tiDJh82jkHJMfIiBn3BB1f8BRYJaVpVNs7slHnFhcx6Ar
	 vVwc5fL18wli3skvBJ4Dh/VriWwsvdc1qUWAqgoie5ZXu/dRKey4z8Br8IheltknRIk3M
	 n56aQbZuE/Q7PU/ccnNPHhkcd9FmwdcYcMMOmRP5PYVuU7zX9R6TmeaUlZ+kgI1fWOzan
	 Ar+7l4E2XR4pLzh4Bvh/IM5lQZ36Pa+iRTwLZQPZ/xDyZIwH3zHTiCeI+sGLZ8K6bwEUp
	 4GpZtum5a5ek7HI3JOgvDGpIJcG6luJVKjTsGS5Jc8xOLfQYH1LDHuOfYSl7ld10lhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdEAKEmQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A58606A697;
	Fri, 18 Dec 2026 15:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GdEAKEmQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607348;
	b=j85SIIckD5ycOJASPwnXjYJPVTgUKTONOTGfOP/sf0A9ptqTHMgOCb4k+RET7BYh5q9n
	 TBnKrjoutRpHKAlq0RavwBfInkk4YmVPwt1fIoVHEAYWk6CbNgooGy7FvN2GY4tlj17yJ
	 z12FwNtEJqs7BjvCMSR8n0MwBeTeb5hKR/Pssl8vhfkbZXvVtvLyHSX+th9N1v7xSr2kl
	 zv9O6mhA1AZqtFCVKdvRx1XpMoXuRiAJ/cV8HwXeq6PMPEtC5Y2tPWBU6E9EyrqPyaBSH
	 RJ0NcG2NlMH5QdOixYYC/1RTjRFRYK/k9R9bHkCj0cB+TbO6AVwEJxOr8k5UYhgqmFg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607348;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i1AVAbnLNPYFAjzmsUpMs7RTanB7mIzu7WDaK943tmw=;
	b=ojbZqPj0k7M8uc/LZf7/XmclhHENvcCCXEcz9XD0q+2tRiyqM661zEQZj0KJmFXzIBu5
	 J9CO7bBApJgwEpoBsw86Fe8jHo+9cM9HX/hjrSsbTNR0iBiu7xjPuSS7KpY58jS2DznUr
	 nxo2RYSYSIjVNxO9OLMEHqlMnfO7xsfjcF9nZ8tWdj+v1D+F1dlC69BO59BuNNOZYdg1m
	 g3tkYAmPylO4JhwI1MzSDr9niEWnu72AhjWyaZINsEPTC5gKEOIRiMOU+nmiOp5PzyVQ6
	 za8RU3u1sv70Trh7etlDaj0ofXxAhZMDw6sKuapqiNc+P5EffK5j6uVU4+beLYOQ+mg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F21A01F000DD;
	Fri, 18 Dec 2026 15:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607348;
	bh=i1AVAbnLNPYFAjzmsUpMs7RTanB7mIzu7WDaK943tmw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GdEAKEmQx/gDc+HlQq9Z5JxAM1SjWp20TM8tedkJ0mY1Hl1KoeRRhm9GrFVtXgMeQ
	 FmE+Vfq2/EryMjZPP5kLF4udOUlJXoqWNtsxx/mCl8UneJNGEh6Hyx9x+0Rm8dacOs
	 jSvdVxjZmHgJmOSyv5+Pjklkbu7RTwMthw6kABcuWFoKdw4jDq//ZmfzLbClvh0wKX
	 kWmRBplcWQFMGCvnemad/NWTouh7iIae2WxYtA+VgJu1rhcQuALWJ3ScWpaSkdF5Sv
	 9GoD3cuWXHpBQKl4Ljr3TxRf/jJdxQHMQX2qoUz1IXhCbfHua39PGskx5RmjK5f0hq
	 PmhntHlmsN4cQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7963D55395;
	Fri, 18 Dec 2026 15:22:27 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:22:26 +0000
Subject: [PATCH 1/2] dt-bindings: input: cypress,tm2-touchkey: add
 cypress,zeroflte-touchkey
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
Message-Id: <20261218-input-tm2-touchkey-zeroflte-v1-1-b3bba093bcc6@gmail.com>
References: <20261218-input-tm2-touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com>
In-Reply-To: <20261218-input-tm2-touchkey-zeroflte-v1-0-b3bba093bcc6@gmail.com>
To: dmitry.torokhov@gmail.com, conor+dt@kernel.org, stephan@gerhold.net, 
 robh@kernel.org, krzk+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-input@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607345; l=1046;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=O1XOXHws8IfIPad9z/MOdaBbKOJWM4SuCnUm6XvbPVA=;
 b=YZJc777orXWBC15C1onVLIMmG6b5rbffhw6LPaAtQhaCrP4kI1pdk984ppDL4DNmbkEHNvhOI
 T68feCKumygAjgEKFCjxtfaYJj/uc8Jy7cJ0GWOJJ2RWzJ+Mg/nxvaM
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The Samsung Galaxy S6 (zeroflte) uses a Cypress capacitive touchkey
controller on I2C with the same register 0x03 status address and power
sequencing as TM2, but with a two-bit-per-key press/release event format
and without the TM2 I2C LED command interface.

Add the "cypress,zeroflte-touchkey" compatible string.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml b/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
index 52dca8b..949a134 100644
--- a/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
+++ b/Documentation/devicetree/bindings/input/cypress,tm2-touchkey.yaml
@@ -23,6 +23,7 @@ properties:
       - cypress,tm2-touchkey
       - cypress,midas-touchkey
       - cypress,aries-touchkey
+      - cypress,zeroflte-touchkey
       - coreriver,tc360-touchkey
 
   reg:

-- 
2.56.1


