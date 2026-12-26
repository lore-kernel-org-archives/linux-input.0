Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320822;
	b=XJjbLN0SgZurTP+LmTitjGdlX75b6qIYfwgYbv3njXd0kOARaO71BL4gPBDBeKU6UzIs
	 qJeO2MPKq5SdK2yaySotpnOFIZtDeREzM7XrsFGbKPpkq6tBAtInj0thspBtr/ayE1l64
	 in2fqkvvXzoO8LuDyqTOlEoaFQcmSdisghgwFLDuM4ABeXee22uoVRkK7mcgQKMurAqzH
	 Y0/WjftotNkZwXkD7T8JkWSbJUPjTa5c/G0rLxjUoyT7+hy0e0umWj5nDnY6jsXTzTUIV
	 30LF96i+dHEYOQBbHdY1XQIUfzxVUUkZ8zsXH5hcRXBztXouqUABdQeqv9tV3UefISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
	b=LhVzaZpe7h3Yy52Q9FKyJhwRlexqWJBPRcf6COmvCiMYgASW80JxiRmg8FWOgMSaHB/a
	 fEqMbSqfOFmLLn8qRmfd1WYiC7sTD6TAp8wRxUmvcktkeV3ORO1kPkTt/NE6py1wG7CDx
	 GyEwLGakoE0wRaBPW2/TMFBx8HnT+J5aDRP0679B2P9jZfNM4ftPCOH2NssXUNfFpVCSd
	 qH3pTV+7SAZuFE2+Wgybwua1ATLP58+Wh77u6L7FLBR/QZTFB0KdqNgG3+EDMyXVfH4gy
	 iPvOxVlkvlV760zHTFnkJ088D2MX7Eiclv2esKeNXInMXJHqqpsz/HDkM368QSE1yBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BC9606A321
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BC9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scJYZWXS
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d6231bbce7so1383549c88.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 13:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798320821; x=1798925621; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=scJYZWXSBOlqpVzs4EAjbXkGpasownwZFzLsvBD/NkgKsrxXVxUgQ/vO1eIwsURXJi
         KStGZyxBxP+ooxx+2VzZhmE0K5MeLOQOLEpCntAXErGD0nGWNYclvVAWV1SBx/493ULt
         +e1XbAuX5NBpsJlRzIM4CDWWzNQEoCi6CY2ckea46tzUoE05cSE4dteLKRDGXB0V5ILF
         +JJZ36DnCpBlc5iTX0yOr+RkmbOmAuYJhdj7LzPmDheREzKpjRjNT4vY/k0eHJDQ8ioU
         +0GpwZEGa/V7uotG4lRExdproFTK9iAhFo95f+2LaPVhPdQH+PaQwCJn3upu2thNtU4+
         CU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798320821; x=1798925621;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1wPk4/AOcXJ3zqcKuRoQWkE/XOREQ5bcx5+WHY5oJD4=;
        b=RcK1g5qan312qGeyrAG/fNUSwx1jzuG3WBp5wRm8I4YJDDh5IBPxuVuD7+/kPlIlDL
         9sE95o5pZVR7oArEIoInYuGHIVjovIHj/4ZAJPffrlf8TdDa/B/+zTnzyr7PPtQOeZkP
         TSUIBaBd0OrVfGJd7tkMRVjpdxljmeYdtIkdPOWRb9gdauesDoOmDcvrklQyRBK/9u1z
         Z7F0w5W6Tel980QMbeoxtJL67rqw2IOjebBNBI5HF/+FOqnDMrnta3Gx1ARPo0QWS+8g
         C2Ryc6gz2bDTqYUaE2RGB2CfrosB1iNDsIZ+vfhKate89cmJo0HXTAT8HskRCvwE7533
         X3nQ==
X-Forwarded-Encrypted: i=1; AL+hErEXzgHAuy8qm4Pdq0Zdpu2T06o5PvAJgLyqRfBZWRAn0YVpVagV6nG+2h9WNwFl60pVE6bh5vDvgT5NGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uENt84yQ6om+WeZjP65KTR0Hbl9Ocnp52psZ4I81p949yhom8CC
	zGncPev6vZoNJYVJXrFlQOKh+c9KXPrUMv0W4aS76xkMGarQkj8mQzcO
X-Gm-Gg: AZFdTZfLW7MKjzkmcWSN1uA+5/ylEbc8yBbnXEqhRl/mUeSw+9hh0eHVGvLrqK7xHWF
	2VPt8DqHRMbWvJdhmBU/Vt3uaS7vwuYnxZcxirj8RVCIw5rw9DvlVjdvF7rt138YjjQ7UA7I86F
	cZ9EILRdvu8D66WfTB4x3f144LIKlRKGB3ndAWhLgmhvFsqfrRxzRNTK2UaSC02FKY8WKJ+qvau
	hhZVNWQ1jmqgDYvgobRVA0kqfbTKkF+nMu8bTp4BRbt0KH2rl3sC7gPQ0dqAjCh7EqGZwh0wV1r
	ETZytfsXU/lRmil5IY4cJ+3i7R93SaCwF3Tlk5J+kH8td9sTQRwBumMh/SGRZDtJ1im2OKf1YDw
	VnCxkBZhry7q5YCXz+9im4jpqMWdEnYa9zgfbNTqwfV9ADEWqllMPgU5pV0G5Dl4t7aM8cLCBrT
	oPTu40IMqisU4d3mqdbi6ZhQuiVhSwAaqToz4Yo+hZjjoegq5WRIBekvThqUqKeuz57cxcT+0gC
	DCcSe5Vca4xtpHko7uovN3Lji0udhRwkHc7s5gPn3qvIGnL+k12yTrNTI5RE+BhMGgeCUa/FtuE
	XE1A1Sk05zFfMmJ6Lf3pmuciuPHjVUexV6jO87jPruxZUAmLx3RXxW3KkrKRlWUkaUOj+KFhrEy
	OoyeM5PgP+62l/Ys=
X-Received: by 2002:a05:7023:c9c6:10b0:1c3:bf29:9e2f with SMTP id a92af1059eb24-1c9b373834dmr16269546c88.3.1798320820868;
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm59249201c88.2.2026.12.26.13.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 13:33:40 -0800 (PST)
Date: Sat, 26 Dec 2026 13:33:39 -0800
Message-ID: <6fcdd8397a4c5eec22b7ff32a02c39c8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen Zhong <chen.zhong@mediatek.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: input: mediatek,pmic-keys: Add MT6363
In-Reply-To: <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com> <20261213-aries-keys-v1-1-1ba26a95e838@yahoo.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Venkat,

On Sun, Dec 13, 2026 at 02:04:19PM +0530, Venkat Yadlapati wrote:
> Add the keys of the MT6363 SPMI PMIC. Their press and release interrupts
> come from the interrupt controller of the PMIC and, unlike on the MT6397
> family, are described in the keys node.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> diff --git a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> index 140a862ecfbe..920f6510fb2a 100644
> --- a/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> +++ b/Documentation/devicetree/bindings/input/mediatek,pmic-keys.yaml
> @@ -11,6 +11,21 @@ maintainers:
>  
>  allOf:
>    - $ref: input.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6363-keys
> +    then:
> +      description:
> +        The interrupts of the MT6363 keys come from the interrupt controller
> +        of the SPMI PMIC, and are given in the keys node.
> +      required:
> +        - interrupts
> +        - interrupt-names
> +    else:
> +      properties:
> +        interrupts: false
> +        interrupt-names: false

Why put interrupts on the parent keys node instead of reusing
"interrupts" and "interrupt-names" that patternProperties already
defines on each child key node? Right now MT6363 allows interrupts in
both places even though the driver only checks the parent. Looking them
up on the child node first with of_irq_get_byname() and falling back to
platform_get_irq_byname() would match the existing schema and avoid the
unpaired 3-interrupt gap below.

> @@ -31,12 +46,25 @@ properties:
>            - mediatek,mt6357-keys
>            - mediatek,mt6358-keys
>            - mediatek,mt6359-keys
> +          - mediatek,mt6363-keys
>            - mediatek,mt6397-keys
>        - items:
>            - enum:
>                - mediatek,mt6365-keys
>            - const: mediatek,mt6359-keys
>  
> +  interrupts:
> +    minItems: 2
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 2
> +    items:
> +      - const: powerkey
> +      - const: powerkey_r
> +      - const: homekey
> +      - const: homekey_r

If DT maintainers prefer keeping these on the parent node for MT6363,
then child-node interrupts should be forbidden for MT6363 and this needs
to reject a 3-interrupt configuration.

We will also need to coordinate with Angelo's SPMI MFD series once v13
is posted so the keys child node is described in mediatek,mt6363.yaml.

Thanks.

-- 
Dmitry
