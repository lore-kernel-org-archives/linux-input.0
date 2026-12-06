Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796526537;
	b=Me4k+bgU7DX4swhgiEl5mtpFX8pO8MXJ5O2Wp4TEqB0UWJaJ/4AP8EdIsD+ygFQp3bXw
	 /BnRP82mElASuIQSl4ZqQHhQHDSgGhtAcRm1JXOIQRpoTi9tuMfasl4iEmRI0se5nIFRL
	 n5GnAZ38eQD2/Tsg2OrQY36ExlyPJc+LYQH2DLMqVbjbQjwJC+QOKd7e7K/MHjvHVw1tP
	 fjb0EroeqgSceOnMmAXpe90V0KPHw1NAyMTdPFb2kD+Vm3XKKA+XHNje4G8/5TAILNChC
	 /w4Kt89BogzrY8PxAuQkeTT/CK0onUcEvEMqKG+G0gRybOquv2Frl/Gu5ChVJs7wkbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526537;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=8nt/0ia4osZwbtqezrgz/XajqCP9F+JYEQyGxacJzDM=;
	b=oon6utYISadEcZuwAXTPCVAlafZZaj/rZG+9v5xz4S7Jfpey1ph0grD33rgMfojXpOF9
	 NnjlGbo6dpo0kWoECNr+teOIEPpwgGmAuTiABvD7fcf1KIrfk3vNbPJrbYYfccy2X8ycF
	 /MKMA3oKrNzhswrBxc9iekm2GTlnxE7D0mW3v+RSmQiyqnNwAYZjyxXtAKTRQRHcff3/p
	 GxNliUqZAT9jsPskKgkATveOLa28KB6RS07PuPSyuXy7akfegHHpJxs38muAgyIbU2gbN
	 pOJ9OwiTbW+xvTDh4KXBJE58LVYstmi5PcnvAD+QpbeYSCb24/iPVkSKVC32i529+HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="acbl6c/P";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5995606A338;
	Sun,  6 Dec 2026 03:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acbl6c/P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526537;
	b=kL6JLTOE317C0h5xxuenNMT72ebCHPCkqqZ4mENp17QIrydyvk9VKCfZKQ3pO+1GSQ8u
	 eNolGMYVCe2nGdX8kX8vhYKk+GUy6NnmD2HIAvoCCPfmxkmn7hfVRQEZDldPbWXnUlnWl
	 5dU8V0f8k2ghQZDJjt8pi/44fQtp6U/PCRGHeZpd46D8MBOdli2OugZuBOgZzEu9wCIW9
	 IAbmbnc37wE/32O/vzP+Eej9yX8mOxulbcM/En6yle6WC1RbmXrUI9RzO5CqX6HluK8i7
	 mZHY2yZyaRchfvyZhTIYNJwSIZiyGmcuAgBUWLKbxuIdmlG9WJuRif64odOFRBvXbsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526537;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=8nt/0ia4osZwbtqezrgz/XajqCP9F+JYEQyGxacJzDM=;
	b=FrI6OaTZ5hPyxD4GkgvIyDvCG48OX9bUY8yxI4KU41teQ6jFt7oZ/z9TjorRqYkhGLqL
	 3hNKdwPHPmi7fMxy93fWetdQkiHAedmvrJSOSmeUsENHc5tKmFnfbD2rlphsyGZX8LD3S
	 ixNcEF/Cd6wXu3t9s7xm0QT/bAPa/Qemk/AhUpiQadCTYNwzK91MR1E6MmhCgEM1kWAec
	 bpvl8I9U0da3bVpCQmXoIW61gFSia76uMFiH1pJb5XeiCBIwPLBLWJCqf6obUL282p7Ip
	 3aC83ZOTBKANovmSMM5tda11B7CU28TTF6DH5UomJzRmcyHzOntuwBfDez7WdGj/1Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76DE01F0093B;
	Sun,  6 Dec 2026 03:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526537;
	bh=8nt/0ia4osZwbtqezrgz/XajqCP9F+JYEQyGxacJzDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=acbl6c/Pl9oieNFeeLd5GbDO3hb/DocmY4LCUMoIh8XzyKPwDOW/QSy4eaYoTVyrX
	 6rNAtl6tBsx3kCKbaxMAcUabCq0J60Gj5T+L7O2+8/B9F/qsRY+cAySbqXARd8CbCu
	 56YMWoURk4NsTAQWb6llNla1uvOWc9ICw/2iqqgCsQqoRJANyk0/PdrfKZlBwG1yNJ
	 kAic/fSKfnvYqHoreDydpIwS/J+6+auUxTsG2ix4ycRh7/RkfU9zf9sq4vNK1JLLet
	 TzJZM8JbM/UF8slGCjuutOtSOTC5cNYEJdhb1roT2otPanBcdbnYErY68ZZ3tZt4V2
	 4XW8LSlDj7x2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 073C450597;
	Sun,  6 Dec 2026 03:08:56 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:08:53 +0100
Subject: [PATCH v7 1/9] dt-bindings: iio: adc: axp209: Add AXP192
 compatible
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-axp192-v7-1-0200fc77da53@gmail.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
In-Reply-To: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>, 
 Chen-Yu Tsai <wens@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526534; l=1436;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=Cfq50NUv6qFJI2Ivc8bPArWWMRDTXe28KewAHxqe9iM=;
 b=pKV9nvyaM7AhzZMJwchCAmWtqBc49OVtTr+epHcYCRXp7viPPOCODxAlYRvCNOpe+tX6Kh9CR
 1Ra7jZTORQMANIAkz2u2hU+tPYYHSuUqLQOLjFZAIZVUy4PjyZvrkR8
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
Reply-To: matemolnar88@gmail.com

From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>

The AXP192 is identical to the AXP20x, except for two additional
GPIO ADC channels.

Acked-by: Rob Herring <robh@kernel.org>
Reviewed-by: Chen-Yu Tsai <wens@csie.org>
Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 .../bindings/iio/adc/x-powers,axp209-adc.yaml          | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/x-powers,axp209-adc.yaml b/Documentation/devicetree/bindings/iio/adc/x-powers,axp209-adc.yaml
index de91cb03f..b3ab1a9e1 100644
--- a/Documentation/devicetree/bindings/iio/adc/x-powers,axp209-adc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/x-powers,axp209-adc.yaml
@@ -14,6 +14,23 @@ description: |
   Device is a child of an axp209 multifunction device
   ADC channels and their indexes per variant:
 
+  AXP192
+  ------
+   0 | acin_v
+   1 | acin_i
+   2 | vbus_v
+   3 | vbus_i
+   4 | pmic_temp
+   5 | gpio0_v
+   6 | gpio1_v
+   7 | gpio2_v
+   8 | gpio3_v
+   9 | ipsout_v
+  10 | batt_v
+  11 | batt_chrg_i
+  12 | batt_dischrg_i
+  13 | ts_v
+
   AXP209
   ------
    0 | acin_v
@@ -60,6 +77,7 @@ description: |
 properties:
   compatible:
     oneOf:
+      - const: x-powers,axp192-adc
       - const: x-powers,axp209-adc
       - const: x-powers,axp221-adc
       - const: x-powers,axp717-adc

-- 
2.43.0


