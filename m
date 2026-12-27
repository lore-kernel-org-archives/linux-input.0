Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346788;
	b=oyepzY3J62lOmU8XrDQh0k3Sh+S20LGtUp8Uaa3gdfr+lu1L4dWsRPnoEPXOLqmGgQgt
	 K/e8BiJ8Hxc7XOKFyPSjsTBcJ8IECQn4OiF8z3d3Sgm2Mgq2/0E3xi/4JALgyMZcTsRTk
	 wXULjBXa5PQxSvQtQeG/TaQQzBxLlVJRhhxHNmxwqsLh4olFMTRHPXb0t27UAiG88Z1y/
	 qKxqCtJpmJP1zzgBxi0HKB2nkoRxFX4jnGN6KVKHk3BS3oZ5nnRkxTqaJB4jm5a0RX4nQ
	 +ooQIEZTro9LrHd/gUTt1Mvb1mGr3cehlDyCqFDKad5gLLKE6t4gPJXjLKaKvf+TwnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
	b=xk7AgUTQ+ciedPK9ZxLraf8joHB39f/86umwjilu/O0rITyI2vNUm9TSUgLVsAKZVTtp
	 OR/04qYXxIC2VTj2Speemq/tIq3uZ4IzAmBrvu4XU9yIDMBYnWqoNy54cEM34akQg6lRW
	 Efzxig5jqPTZyRt3RRiS2cceUxPgEMqLhdWaTqciGnzDAG2UEZYjTantuUh59FZFmAK5l
	 kI/8U7OmMgG7LPUBcAi0lxZd59kWWH8Xa3alwAg10g0rp2oD9pwFYCNw58tv6yP7nuh/O
	 DJpV/fT0C7xT752O0BDtR8XybR/Mf104d8VOGOARMviwK4iNKZHWIfBlRB5DNa/4uPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KHeHfN/9";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372B7606A32D
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 04:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 372B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KHeHfN/9
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso3262079f8f.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 20:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346787; x=1798951587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=KHeHfN/9OiPRvRMhg8INUWc7WlK9a3MwQx+VTfieK5pd8WCv7IoWQC6IPtAituuBKx
         9RQP/rOgax+BbljXT5c/bxktZUVCp4j/UMybZZCFJQiom5bMdHzfXPytRzRpbObj9s7B
         4SPDFRGkHmYUbEJHUDjbig9erq95dWtR2y1V6QRkMHqfDLsqdw+XlSuCHZ4CP+abj2D+
         Se8GsW3eY+5pUyyRKO+kgO7zQbrWEqocQUteDOYaCw/m0FBKx7FaQFvpKOGDou2cMelF
         R/bQJhfrwMOi6JUFnXxlceIobzVJbYAE4g7jgINMHvKO1NGZqts1fjgJ5br62OUNQWW1
         8k1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346787; x=1798951587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lq5GK581V8x7ovO5oAhOTbEGADqrrK51A5iNkY/jsEw=;
        b=TkwyLIn9YoDj7lWPkgwhZPwA0Sf4Nx1lT1YIY0aGDAhFR5UxpL6tI/bLD51y3I1YYE
         +VNPwCf6ag9uKF90ZPVLu9I/ASLTa9v3Gp7025xAtDSAtTtU0TKeSbumWBr4F6x5O1rg
         ukv9wl6op4KgkXDWbE6e2RIdMzByTKPZLbqqRFkb5K9uPJsuhQIRIs/M8lvnz8jmnfqp
         9LMZy+amv2DdLkN1sY7kj2knAkHvl2iN3G/ep7M4ViZJk2cfCJFdoEX3uWGId5Ow6e9r
         BOioCqiHDOdUNuYZoafnoX6oN4BTHjTz9quPDygzXOLnHu1qbMcjQefEq3yZ0chN8eux
         6S1w==
X-Forwarded-Encrypted: i=1; AL+hErGsW19/MJhtzekb8MHgSCNa2tdULrY7pYfpH/tt+F+KYlVWgFMHAbDomuLnEM9saTR7S6ddULudCuo1mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHHJisoM7DJENXQPflXvLSzs8bQicfdtUBALJNJbvsiUNst0qv
	Oy2EA1oQEwAxIJ1zgeOw25XRXw+xqVHY1RvOctXsAg6zz+oMFAQJvBfi
X-Gm-Gg: AZFdTZfMQa4VmcyyMslBPZ2nx6hkTfopWEiXvR8c0NZQPP87yFFMC1laEXo3XbxFd8o
	unBqTvd8c3B0NnH8aZPRy1Xc/Id8hXPod2RHdZOcGESggTe66V6t+dd5XzLh4FxhOZngbBsKpiZ
	4+zXOmT8wYiGkApRRYyHMeegY1DKmle7GLUxX7/PKsdtwbrCA3d0WadHy64ZqgdgGLUu0Vut2Jz
	9/A41QbSWM8X0WAi/Vs7Zo2TMpUnHOV7b7a/1HqZixZUvBfuquWltYVlGLMK5PBRl3DQ1shkQ6K
	NiubS0cauts+aKM7K9WkTqYittcABu+WcTnwtj46ed/eBOMPm2eyCm5x4492HMG4yphd4SLfRZb
	PQa+7g3XI7UxBHqTYXY/OpOCQYR0oHuIDV7TNCy4/AzswOVj/plh/Br2uUmCRJE90Nag+fi/gFM
	xiObzSu/4jC9codtfvLTpBeFsBkpu0vyGnjG+jWtruxB6KX7IlCpgb+AKgDak3OjNcbea0USE1Y
	M/4LOVS+HfzmIO8rTYJqrRwxXALc03OhNy5hkvvbulBKpQBo3vGLfFNtyPV4Jy0X/KCFbsMFx0K
	BRkMMsMu4W8hfGsl4u3E+xJ9YwS6+PHtZUWp8/4gQnjGUPwW6YDK2JZO2DRsfmDJH4B+T4GqyIh
	Loy+/ZTceqWKxJgQzqn5VhWzVBLxyCz8Vz8mpi7kgtK35aQ==
X-Received: by 2002:a05:6000:220a:b0:4ef:9836:2790 with SMTP id ffacd0b85a97d-4f00deef10amr26770325f8f.35.1798346786566;
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:26 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v9 1/7] dt-bindings: arm: qcom: add LG V60 ThinQ 5G (timelm)
Date: Sun, 27 Dec 2026 05:46:17 +0100
Message-Id: <20261227044623.20952-2-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

