Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750660;
	b=CZXOGY33jqnswjIqlDZ+F0uGZ30U4+SaAxoBlhZGUk5gJ9FWLisFiYrL0deQBD6U+GQb
	 g/z1sSXopmi0qzIRa3EgV6pJklp5Q8rGcYFpm8mdOQcfF/yuvtmFsh5+5enG0WvkNxpJS
	 t6bNrDtkS6okGMcSXg3cRlTAoXBWu1+ny9Q3pWAa0whdUoTgSQ1diLG0LGEcov1ZAD6GZ
	 yJ5vJCEkUufhLbtkkI2ztT68PP8sk5IoxmK6Ao6woAxkmvAaB6wlG4VBZwuwH6vmRIlPe
	 tC7wZzKUUQMG5yj0IHIriwBZeQpbVNrkX7KSwmeprEmTdU+q2eChZs4DHHIknkRefyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uUnww2q40X4gktfe+JQFZ9SXFkSd1bfgp3cqv28rZFY=;
	b=IyN+nZ4NovPy4+g7pcK13UzL/Z2ioYOtYtlEizWF24RzBJohrnr+IYwDdHSq/tRj62z3
	 +4AsbZi7nrhVClSVaDlo79H0rglyue2iXRKR0xIv+rYPGIuCw4m++Obr0yxKxgtv1YVsY
	 Kqy+mpQs6L1ovSvImcXh+y1YZ5pRu5M+IT2AhxqsJ00DkhrOomSxvvMLqaBx3/ClJXe7W
	 dgzjZrPs1HJzcrzQKdHw9czGjbjRUEU6IVo6h1ckG7P5/WTwPNPoTD3wn4r7jWVEK7NE6
	 OUDEv1WzmN1Wz4NqB/08VUROHPPzQmR3YUJffMeP0N9z6J5dpxmnFOL8VoxCFBRinoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQOzkD47;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8B5606A31A;
	Sun, 20 Dec 2026 07:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQOzkD47
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769F31F000D9;
	Sun, 20 Dec 2026 07:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750659;
	bh=uUnww2q40X4gktfe+JQFZ9SXFkSd1bfgp3cqv28rZFY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AQOzkD47MesT6Oyl25AMlBfca/ga7zsC+XPJd+cWERjlkG0Y8R8odDbyPSakpjiG6
	 LQl2x4aOOVZGvM9Xzk1eLqcZo7wmSkZwyByrfkysKFsb1QAoqhluUAnmlsc8viJmu1
	 zxbR7TFbtV+2/dTabKGlVeu8rZbnjdwFA4kKbMwPz30AYOR4pl6OMiLV1jBO/Q+KKv
	 ZvcPC2+V/BbuoKc8XPgVh1U8JKZNuFd6mLfoWt56/EWEySd59rJ6TkStWWDDVy0hgl
	 LNnAr1HseWF98V6WOSza6octqmL6eGMe/uNRSFn1WqIHfGLwCE5VYtO6r5dxa3dFVw
	 gujmuksTf8Kvw==
Message-ID: <sashiko-outbox-280144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v4 09/13] dt-bindings: mmc: add SiRF AT550 SDHCI
 host controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuugo Yoneda" <yogo.0917.sabu@gmail.com>, devicetree@vger.kernel.org
Cc: linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261220-at550-rfc-v1-v4-9-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-9-15a6f2a10d4e@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 07:10:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mmc: redundant no-1-8-v property in
  sirf,at550-sdhci.yaml
--

commit 6c9ca70c80c50788b5dda8134fa5a7254e6f24b8
Author: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

dt-bindings: mmc: add SiRF AT550 SDHCI host controller

This commit adds the Devicetree binding schema for the SiRF AT550 SDHCI
host controller and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml =
b/Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml
> new file mode 100644
> index 0000000000000..87928502367e7
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml
> @@ -0,0 +1,50 @@

[ ... ]

> +allOf:
> +  - $ref: mmc-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: sirf,at550-sdhci
> +  reg:
> +    maxItems: 1
> +  clocks:
> +    maxItems: 1
> +  interrupts:
> +    maxItems: 1
> +  bus-width:
> +    enum: [1, 4]
> +  no-1-8-v: true

[Severity: Low]
Is no-1-8-v needed here?

mmc-controller.yaml# transitively pulls in mmc-controller-common.yaml#,
which already defines no-1-8-v, and unevaluatedProperties: false allows
it automatically.  Unlike bus-width above, no-1-8-v: true adds no
constraint and can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-at550-rfc-=
v1-v4-0-15a6f2a10d4e@gmail.com?part=3D9
