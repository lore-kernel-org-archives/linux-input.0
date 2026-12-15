Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309256;
	b=bGlOiRU5Erjh9I5J4cg8AdoL66pTeydQuWyJFwnWU/zE7+VKcKLV8CgAeNG2YMS5nG44
	 KC3vR4/ax74lf7V2q/rjuyDZxKtbFWXjfQJWcwdrF3sAcZRSMaFXSuLVZSc3WopEUzDKQ
	 niGjI5dLCxIyr4ssguiyIkllbx5diDQY5rYWY9aHnKxsBV2N8t+63zO0KnQ1xTFZmtdpI
	 A/LtLiX3YUpj83BD4AbzOAH6TmJHVdiFDSLPq5w5/VjUBQTBzeqLGU4hm89FwvaT92M3Z
	 XgwY70CWqcs2hq0yvxQClkxoSSCbf000EKFIYgxnAD2ynGPs/ojHk4tmdRod2bBf8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309256;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9LPhQsmWXRcxwqT0RibztqLovSa5nSnupmq3uPmoJko=;
	b=SGpb9Om6hFfzrqeyOfWU4fO2RIGNm5UMmrnjEuY4hSrFlsd8qZ5jYeRGlCoV/3wzaRLf
	 8BCqhJN6F/Rxd8SrMHa7kKc9fgsih66K8rLj2x3YhWXuMHGadmfoApj9kDT//ZafCc/dL
	 InB594Suu6xZQfAsT1amCEJq4KSpHBflCB3avCMGN4hCGtBERlvbo6PC/1c1pT0xZj9zF
	 aTzY5LFCN80MQrFh0pxwcKKcI5PSEzYpdyTYtDTTMpOXMHiGzBfYxi8sqhKsxpJBLs+DX
	 QwdlGDl9rnTK0HGaUdJTVZ4zneacCNzaOWnMBG8aSAsEFzKFxXtKqX9cSk90pZn7yBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFDBSduU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BA1606A31D;
	Tue, 15 Dec 2026 04:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFDBSduU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 528041F01564;
	Tue, 15 Dec 2026 04:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797309256;
	bh=9LPhQsmWXRcxwqT0RibztqLovSa5nSnupmq3uPmoJko=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nFDBSduUa/WXe+RSYJpSbQOrYhtsxqOlC9YbP4En4WFbCb7BMxt24lDcpzowy9pqg
	 j/gtyFV9yVyPPN7bz3+DJ2kjrJ2+oDHATiRcEgsmIVlV8XbG071psGTnWZPuyAtDXU
	 czsRBVUN09fWrbvZYFjTO4QrJLE+mnIs2cEYcBTz+wRT8oYlMxsBnAnRKknEVR9zZT
	 ng1UnCdRS/n4af9CsMlp+FLQiVJrk0WkbwiqNKDZulLkw3NdlkGYsTCK99Eo/vDtw6
	 BdQOO7F9+imOXhYaA9y65YNqkF0kfBDk0zzI+0GMbDKluLuRheXJjitPYdVdN3ZAdN
	 zVkwZfKZXfRnw==
Message-ID: <sashiko-outbox-269984@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/6] dt-bindings: display: panel: add LG SW43103
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdur Rofik" <rofikcoga@gmail.com>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215042726.73674-3-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
 <20261215042726.73674-3-rofikcoga@gmail.com>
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
Date: Tue, 15 Dec 2026 04:34:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: panel: bare DDIC compatible lg,sw43103 omits panel
  model
--

commit b3f02d6f52d1977e070a724e5f930f749888d14b
Author: Abdur Rofik <rofikcoga@gmail.com>

dt-bindings: display: panel: add LG SW43103

This commit adds the Device Tree binding schema and MAINTAINERS entry for
the LG SW43103 1080x2460 DSI command-mode panel used in the LG V60.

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
Should compatible pair a panel-specific string with lg,sw43103 instead of
using a bare DDIC compatible?

SW43xxx parts are display driver ICs rather than complete panel modules.
Tying the LG V60 1080x2460 panel's timings, DSC parameters, and init
sequence to lg,sw43103 prevents distinguishing another panel using the same
DDIC later, forcing a schema retrofit and a permanent legacy driver match.

Sibling lg,sw43408.yaml had to be retroactively changed in commit
dbb5d6010c1e ("dt-bindings: panel: sw43408: adjust to reflect the DDIC and
panel used") to pair a panel-specific compatible with lg,sw43408.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215042726.7367=
4-1-rofikcoga@gmail.com?part=3D2
