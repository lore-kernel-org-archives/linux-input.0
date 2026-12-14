Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243116;
	b=D+hFWdSSB0B+V+S5vgf2N3CTvu34fIzigJ+nwFqPzkZmJR7vUx+UvT5hGN0TF+U1eXYZ
	 fToVv0uhRY9NqPriezkUklBQsUBtzoBNFoqlOyQQQYHNcpg4q4gqn2b/78MQC+CzULeVM
	 q4ttgksYdsJkN3pzCFKFVdpoKNQVEc8yihyxpBrijNJltDlDWupiykD/bcyf8vhVxz8tZ
	 cY94znMSfawF4Mvz+BI/CqFeP8pTJRiwoVbngJfOsQRcsr8DjJ2Tkxx+yHLNl4m1AbWX4
	 Xp6kaGpm+N3nmVlhMipM2EdOkHzInEAirLarfMgUxVMDzr/Ptz8c6FH39s47XbBbi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243116;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6Nh/8Bf6W/4Nxi7LuZElUBc2Pbiwu6d9tRGba+Ip9aM=;
	b=Mc8E3vI5zqHfFYLIjBynUO59f1xxKn0qoQgdeSB0RWGkZQOwS5CU3cFp0VlfyGzTh4MO
	 ZiAW9Gm6I7654Va0vUquu1O/KztToNud0MnltPCHPUvNEcfGz6wk7WEkxbsu3CeIM6ctI
	 0YDYDnyCJAQ/ioZajCiTszai8Y739m7F5paxQxqaECe0dQ180K7m0NNutvjdcTgPh3eN7
	 N9IGf2oNN5rk0DHGVZKFe2zARPPuJtjQfp666DebSIxiAaHioGe8RI+EbJ6yTleoxMCUy
	 EpRHdJA1TFD+vGqvLIN83dSJDyT5tn7LuI3fR2uGz9b4JJ49qXF3ArkmCvflP9t+vcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZXoJwCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6F7606A31D;
	Mon, 14 Dec 2026 10:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZXoJwCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216091F00936;
	Mon, 14 Dec 2026 10:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797243116;
	bh=6Nh/8Bf6W/4Nxi7LuZElUBc2Pbiwu6d9tRGba+Ip9aM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LZXoJwCbCo4EnocEhRWd3xEUnPb/NqNSkq7yepv+z72J2L9iAarndiJT+W9KWD4aj
	 nOdQcR81Fc3Hx985kXOUjNmlM2OomJNo0JORIZ2VC8o0pnuSfnWr1UtcEANWI4CsBi
	 +BOG6izBdzf2M+BCkyQqiaQUp0kEM3iwdOaI9g78GW9X5tUBhUxdsaJUbDSvm4yGDQ
	 0vtCuNDNMWVJzE4PVIJieYFPnFiR1uriQ8cxyLsUReo6Bq9CkrsTx+u7biH6Z/bshF
	 Co4JqGXHPXvQFj+/5K/GsITIDXcd6kYeHGzXx7548Y3/tkRU/MVZm9lYpXeehBy1sX
	 B44lEV12OJvkA==
Date: Mon, 14 Dec 2026 11:11:52 +0100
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
Subject: Re: [PATCH v7 1/6] dt-bindings: display: add VIEWE 7KF82 JD9365TX
 panel
Message-ID: <20261214-big-sage-hyrax-bccb71@quoll>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <tencent_5EA1FB93D66F246AD178C1479FD5E6771F06@qq.com>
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
In-Reply-To: <tencent_5EA1FB93D66F246AD178C1479FD5E6771F06@qq.com>

On Fri, Dec 11, 2026 at 11:24:26AM +0800, Hefei wrote:
> Add the device tree binding for the VIEWE 7KF82 720x1280 Jadard
> JD9365TX MIPI-DSI panel, and register the viewe vendor prefix.

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830

> 
> Signed-off-by: Hefei <3066883572@qq.com>

...

> +  vdd-supply:
> +    description: Panel VDD supply, usually 3.3V
> +
> +  iovcc-supply:
> +    description: Panel IO voltage supply, usually 3.3V
> +
> +  reset-gpios: true
> +  backlight: true
> +  rotation: true
> +  port: true
> +
> +required:
> +  - compatible
> +  - reg
> +  - vdd-supply
> +  - iovcc-supply
> +  - port

If this is DSI only panel, then port should not be required.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

