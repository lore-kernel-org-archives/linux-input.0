Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798347174;
	b=kwM3igdfcNjNjQJ15VOA3AHXaPielmYIlDFJDkTR7GpZB/gLyYLChJbY6rLXI4JMWlLX
	 oIzl0tRR7tFUOso4aHn7GLTY+PITZ4DV0gKljVPJMXQjqtP6RXkHflAPE8OImUEv7LBM+
	 9s4f87Qtxb3Cee5YOujwJAcM6UwFeH3bjqkFR/BbGI1+ka/xpo47evcOPdhY5WnmJXHYk
	 4n/vAHpAwEAL2EjdNjIPiJSI4lTw801ZlbEqDHrxR04QBb2SygerIyfWDYEOxcJqJFGXC
	 4+arzrHPGoOShlXvkyDv/XVLujLjSNLVOS39j8I2Q5vL+gdXo3KmjpPocpUlmQJG3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798347174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SbqadItYllyNv8MxIBDMD8cAzoRW3Q6w17r7/YkcYLc=;
	b=zlb5kPcL6sxA/k2Pj8cf9Xwx8xfjt+OOMqbkZKKZXIlgdqSJADKOkoaF7iReej+bxFSF
	 WlsV4xAn7BfCuBYWZB9JDTPLSmaeDvo/09o8sZBptlV1RAfMDteAAg7hrDnI+4d+hUOgG
	 HfYqRvI8ELAAshcs3M+80zfg5qDGgY+LB86soblqD5p7QIS5sdCS6Z709aEjYX7PI2qYp
	 8gheVS+zMZoYgTb/6hJjyd0xkMAZk3JaFV5q4kTbOj4fy4/hA9s8rEGStpqcUVjiEzbC7
	 uCqfgn+DVPb/hUUmVHiMLlJJbml5oX17CtPGA8ZZMhL+Wsg/tAfrceNlOrycqjECF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/KBqGNt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EAA606A31A;
	Sun, 27 Dec 2026 04:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/KBqGNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547DE1F000D9;
	Sun, 27 Dec 2026 04:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798347173;
	bh=SbqadItYllyNv8MxIBDMD8cAzoRW3Q6w17r7/YkcYLc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C/KBqGNtCIoUfczSJNMJ/ERTiS9UUdUwZ6WomEUFZVeirq1OtZQO2UsaCHnc3itUf
	 MYKE9LbsQKzmarfdBabRX2Z83bXJHa4FM/bWpBxK4GATF6hrjeYrwDUcHpV7PlIXFx
	 TYgB/+2uZfjEW+luwyNG+OEAgPWr6QzUCi63I8dMpFFuKumPwxG2MSCrbrQQ171Ktk
	 YNSHV97o6tXYAGetAJdoAbw9YI7UrKmLBh6UKael4Fdoervb7Tf76IW1j0c7U4acTM
	 V7g6u4QQacipk8P962wnywtGd+uzfmcsCcAD4FfySMZRQgX0BbTiofMLjJI0S2WdhX
	 iDQngawbQzF/w==
Message-ID: <sashiko-outbox-289409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/7] dt-bindings: display: panel: add LG SW43103
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227044623.20952-3-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
 <20261227044623.20952-3-rofikcoga@gmail.com>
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
Date: Sun, 27 Dec 2026 04:52:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: panel: bare DDIC compatible lg,sw43103 omits panel
  model
--

commit fab1b4e3b8d68b3dd894dd1fe9c11e2d3495df2a
Author: Abdur Rofik <rofikcoga@gmail.com>

dt-bindings: display: panel: add LG SW43103

This commit adds the Device Tree binding schema for the LG SW43103 AMOLED
panel and a corresponding MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.y=
aml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
> new file mode 100644
> index 0000000000000..971547c48bd6f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
> @@ -0,0 +1,67 @@

[ ... ]

> +description:
> +  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (t=
imelm).
> +  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interf=
ace.
> +
> +allOf:
> +  - $ref: panel-common.yaml#
> +
> +properties:
> +  compatible:
> +    const: lg,sw43103

[Severity: Low]
Should compatible pair a specific panel module compatible with lg,sw43103
instead of using a bare DDIC compatible?

SW43xxx part numbers identify OLED display driver ICs rather than complete
panel assemblies, as in lg,sw43408.yaml after commit dbb5d6010c1e
("dt-bindings: panel: sw43408: adjust to reflect the DDIC and panel used").

Binding lg,sw43103 alone to the LG V60 panel's timings, dimensions, and DSC
setup locks a single panel assembly to a bare DDIC compatible as DT ABI.  If
another SW43103 panel module is later supported, the bare compatible cannot
tell them apart and will force a schema retrofit and a legacy driver match.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227044623.2095=
2-1-rofikcoga@gmail.com?part=3D2
