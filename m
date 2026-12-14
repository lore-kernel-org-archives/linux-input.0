Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243206;
	b=U77J11RpG+DxyxdKj89S/IDnj4RyKe9pCcZGSgAsEidF42qeHlb1gra5xycLzoman/Xt
	 SsQrXvTUYmylHWE+TDY9JBi2HkEj1prhiDCeFudH7YmzYM2KthBOWKk3YvTdWN5Rzd+Qn
	 V68qPqwhTfq9jtEx8cd7DuCDBH3vNIlF0vDU4Va9EBcSqi27suA/gNQq7iT+YXm6e13aK
	 F5SeCHZtcnVNSY1hOnFXWVH5VHnPRb1k+Vah6wZgmskOABLtGHtuP9y39+kWMzhkEZe4j
	 vi+QxKanp8x7QWvc63h2vTWVGsvbuRB8rhDQZAeksLpSB89N/Vcn+Zb8Gv4g1JSUkcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243206;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xBbGy1qjvPRAVEDyn8CoPvZA276wzE6z1LenngJGB+Y=;
	b=5UERhMWhPB15/w6SRY8v7x5j/39DFtroPOhJBe60gDU5KHxp072YwI/JflxmRDMaJHH9
	 wfSsXzH9Gx+R/lXoUC61NHlC+uyc7vAqW+G0UuzLAgJtnpPY5F9JxluWYImheXTwAbmD8
	 myPmSrW2SwXBxpxQgUlsnPBixoZQVTSoWkj5yDOx+zd+Gbb1iWcYsHvrlDZKkQql776v5
	 nu4bMPi1KsQ60JB0flKHOg/LYGBeyJ3bsqr/fh/PLjlGEOdhCWH1LA46nIUyD0YnkEXD8
	 OC0EF4mZXlrLRYMinnJdrlNvnWO2Zsupvly8btXSQVBbkhSMf5F/66bdw3thE2mLvwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMAl+dh0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C34A606A31D;
	Mon, 14 Dec 2026 10:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMAl+dh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696D71F01565;
	Mon, 14 Dec 2026 10:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243206;
	bh=xBbGy1qjvPRAVEDyn8CoPvZA276wzE6z1LenngJGB+Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QMAl+dh0vBwKtXY1YGDL5ZoOFUEcktsnS62dUs8TPleW6PHQexleb2O4QeJqXnetj
	 D4sYRT6rnxRWDxh47YX78jUpNqw1kjwsZsLilS55kanalXhWz+hlG/jkC0WHFeKn0P
	 Q7I7BxRHlESGdAbJ9XreNNOlnhqOBhnW2ZHxq5B6+9o21AOTPBf9s8M7AOiyqh3aim
	 USgcvgmfXZsmO60ImDiDqn4XS6bKz54SLNOaI6LZkvbiwfrLP4AUxXihj/0V21bD/u
	 KhzhZn0ve/TPNSpKnKeIQEG7B3F8MeTONXle4Fim4WHOLiQbnxYdRzzeTzL9EEPyD0
	 s1mBBxDSRzf7A==
Date: Mon, 14 Dec 2026 11:13:23 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hefei <3066883572@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	linux-fbdev@vger.kernel.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
	airlied@gmail.com, simona@ffwll.ch, maarten.lankhorst@linux.intel.com, 
	mripard@kernel.org, tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, danielt@kernel.org, 
	jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, rydberg@bitmath.org, 
	deller@gmx.de
Subject: Re: [PATCH v7 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C
 backlight
Message-ID: <20261214-daffy-righteous-skunk-d5382a@quoll>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
 <tencent_387E145A897CE311E63CC9FF86A18E8C970A@qq.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <tencent_387E145A897CE311E63CC9FF86A18E8C970A@qq.com>

On Fri, Dec 11, 2026 at 11:24:28AM +0800, Hefei wrote:
> Document the I2C backlight MCU on the VIEWE 7KF82 module
> (address 0x45, register 0x86, brightness 0..255).
> 
> Signed-off-by: Hefei <3066883572@qq.com>
> ---
>  .../leds/backlight/viewe,7kf82-backlight.yaml | 46 +++++++++++++++++++
>  MAINTAINERS                                   |  6 +++
>  2 files changed, 52 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
> 
> diff --git a/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
> new file mode 100644
> index 0000000..e65aa4c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
> @@ -0,0 +1,46 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/leds/backlight/viewe,7kf82-backlight.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: VIEWE 7KF82 I2C panel backlight
> +
> +maintainers:
> +  - Hefei <3066883572@qq.com>
> +
> +description: |

Do not need '|' unless you need to preserve formatting.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

