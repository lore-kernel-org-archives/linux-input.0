Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355750;
	b=e4INtaaPGJ4UaRmPm8GGZwcgymBmNHDMuz1muNKvckfju6AXfIebtKhG24AAI0BgGXrR
	 Hg8dhau1s0Q37daVj/IoS+XPwnZv/kVh4Is4+mXb3w/LhSENkHtEXWgjLVjQU0W0sfRGA
	 PGAMidSxZAyZae4CFYfIGjuPit4YVDFNi9q0MjGcySSxMefpdmK0+iKqA1A8WJ0a7jmm4
	 SuuKCXHlJytw+s/3D50/vdb4MaRYz9UEXe2bGsrN9LAveXtL+mfuJ3q2tg4YB0HczZhKU
	 H0wFMsAF/r/0u0+X9FMjCGdk8khA+cl9Ho4TOBZDTRXlpPuExkztMJOfQYf3yDxdPxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=X4t8/TZ5jolRvrQ/Pxqa7+9BWO7AtkIWOWO3e2shP3Hl0/YF88akjwaqv5NByqgAHKDM
	 649AkUBmSru7ZYoHyDamrRoU5z1GTKiaLlnBcyJhvUt/+iCTX+mkuU22RXRnKhDnbJAKV
	 rLaDq9huqtptaaqk1TSB5RSx07DJRR9Z9ryTi9q1qic2NGnZXPwls31y4+vu3Xel9vSxz
	 A6OiWweT0Gnv6OqMFqxFvLu1m9Xq1p6JMZVJX01IT36tZcaZ1ihnGHEB6cEiB6OVTepym
	 r+eQL/opXpO6+VTqZ4aJz4nD4C9M2eUHMihWH2dKFFKOJEANIxq2jkOmwjywe+AUiGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4580606A331
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 07:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4580606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xJoMUAYu
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so40675235e9.2
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355748; x=1798960548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=xJoMUAYuI2X5IVzZGX8mQmqhig3L9Kz42g9MkujrtYGeD/iybwNXRJTsza0oMTL9JZ
         kQZeZzgLsWzgw+H3ScARMZ29NPRZi+l2NWQAM6tHblBlvK12333rW5B6E99n++haiyTW
         Q+SZOqpSRIvB2vs5N0oAtMpBo6vv8jE7RCbcnL2udxC1orSptPG34IdJiLCuSmRMR6Fj
         rastg/tv9PK4gCKWI+FF65ku0LR+4E3MtIUgbxChshFfZUXoJR20/goVnUQnVBomHNs4
         d845LhqY7+TFKuX2IPIw6kO2xx3ocXSXG4gx/C5Az+coX3X0luvTuTaDpBipEVJskxbv
         43eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355748; x=1798960548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=l1q1TI3gxgVZoA0tKBi/W+i0zZ5pm/6RR6hMwdJR+6Qn2D11ZqGlO8vRrMX6ZcuoHf
         RSBbqG8RCTfJGwR6dmC0cCLx9W/1lYYc9kHpoV+45dPBOP4OCELn7dwcu4+mJGhpegym
         JUFii7IID98R7Wz93GJyWlCsBD/Vu6/9dyrSGbWH1VgBI6Whnh9i3BatoZAgGFWInn8Z
         s4UzZhLVNV1GORpUyIv+8HPtOQK7MKjHy+Bwr7IK7xxzgzQab6NKP3Jn90agc/5Xl40k
         fHniePFQlK75AzTnk8avMvz7uLXdDwc4Ml9fKMJRR+85AvylLxG4qeCNVWSa9L16AsdE
         v5eQ==
X-Forwarded-Encrypted: i=1; AL+hErEU66P9tI0h7NYYJNNlv6CeUl7VTAvVVITgSboXmhME4zAf36xS0xGzMLC6IvLVSrIihe2ZQ4qNulDhVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFx6Q0y7SDx+MEnjy0UKIk7XLTLalg4uHTRRwqvxZJIebxNRuV9
	RXlDTxO7/4jJn9vZp+Me3RoaErVLU3UcDmGVBi71eWyXp89ibdMiDuCdYcyaPGqo
X-Gm-Gg: AZFdTZc2vF8tMSsw9Ske1q+/DgF0d9QdULr8ERXzHUhDYf/SlVIL0iX+xqCszM/7wls
	C6WUmP+p0XwypoUWeeyASYHyu34L5EtcGanzfWdLh8euBVKG5PNVyeWGSUTn+SoNYoRQ4arGGya
	SeN/RZwp7Q6Huew2j9Ct4pXZ21jEGHjyWJoIpUTWZX9E2aKkloJZFKD4KskdD/HvtWDaSSY2Omh
	4vCDfwKuLqclACRZXxxTX73nkmPw23KducwKJtPEMsJP0hWMTFmX6D3RmrmWPxt7rwecYgiFvAW
	OMuSAOFzfaDj89UcD0tfPfYIaYTsg4lCdXnToSYejq/C0pcZDzSYTlPISzczTECMHhtm/E1xZ+b
	SYB37RUiCpFN9Trh3C2HtFmXdW3ODz/bmctxa2Ge8spdaMqEKOjzeFHb0MuQG1KK4l4mBs7t27f
	4VHlUIrGOTrUU86LGm0OIiaM5OuOKUW9PrXmi8YX6qKY8BCHu1avjCUMimT54XqvEpyZF/f0M4Y
	AQ3FGD2ng9wdsM4+6/NCX+DaCnHFYbW4Dgjbl5ty9rPhYVgpF8uN4nDvQJArFfNyLtCevZbEHv6
	Ze/t40ZYHyUwKIiLbelcAsfhXiKWgP/hY24LEUD2arr8yDdMqFJzmuujFwyPoFfTkkejE+SQ8/w
	BOd8176qzEebWYSwfS6GYNFYKwuToDSsRui/oHpjcTeQ+
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdcf8b637bmr243423245e9.25.1798355748167;
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:47 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 08:15:38 +0100
Message-Id: <20261227071544.11513-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

Document the compatible for the LG V60 ThinQ 5G (timelm), based on
the Qualcomm SM8250 platform.

Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 121ca557ce1ef..85635a871e7f3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1139,6 +1139,7 @@ properties:
 
       - items:
           - enum:
+              - lg,timelm
               - qcom,qrb5165-rb5
               - qcom,sm8250-hdk
               - qcom,sm8250-mtp
-- 
2.39.5

