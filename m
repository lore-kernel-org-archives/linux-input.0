Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574975;
	b=SFhAIPtCQWcH7IOdbzUTH9teHhsD9K5rmJJay8fi3QHbtXfulIWeeAqzvR2Jtg9XzkR5
	 g5MAYX1594O5vwhWWr3c7oA5pqFBpT0t548A5I1GgDotpVdTAJoy3fOEgdTm5KflewNO7
	 zg/Lr/gORIXZ9u04H15WJgEeaR1Xegpu+GzPsR/SNWUxYQD/olEZqnFVFWDvk1humr01u
	 jaygvgZMaOBrfV4wwF6Ymz6RgY+0wE5xx4ZmbVc9PgrqC71VsbyiF6T49O3rwUk35pXMP
	 oY884zOGo/Xnn6uoG+Ny/LPNUIE8cWFXk2wJIEXQ9b8j1ycNdpcTXSutrvL3IjBGOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574975;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ib27H0DBKe6yTog2FYYRZdDUUWdE0+XYfEtM4Nv5krc=;
	b=EjiKkj51tnKrX/kqfJjW1nQ6qjSnQ9WiDzQ/KS2i5s6KptQ/p8ztYVxq4YnKQvulk4sB
	 tf39N5H3jDCT3pd3v/mDpCPNmCa8N5XGn0ofrX0zzxTnIBge93MnoeeZ1CiEVgQFgzogG
	 yTlf4DDdBQJfC19mqcQ62cX88f7yykaqWSHNWijdm29t75sFjlNFEcXhA8oDWlrMModLH
	 C5b6N+vnDu3fbdZ/om666F6qniA3Oi4ChbdGgl8qrQe/MIylqEed1T2udynbbOmLbfIpj
	 y1qZKUevA9CeoNZH+G7nz2dP88I7s7e/oh4BWttFC8dlTZapRXfOB0B3aJt37ZRQ/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8G7GmMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6472D606A31D;
	Fri, 18 Dec 2026 06:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8G7GmMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586441F000DB;
	Fri, 18 Dec 2026 06:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574975;
	bh=ib27H0DBKe6yTog2FYYRZdDUUWdE0+XYfEtM4Nv5krc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j8G7GmMKsoeQK9ESvI35ioZyBbIHpTv0BmULPC2OdZxzYbSyQjfHbKErLb3nRyMIP
	 gb2wIB5tTxCHGgT4rThGcO4ceyJKvdLWjFr47wbZvfOni4juulcOVrKSkJ/TsxUNV1
	 JruSUpiFtveRJ0g7Z76vNlz1J5rLTqzuFvL8FuRYzwytNqX9C2nxY8Jk4Et6ba83mq
	 EKcINZb1wFtvw8ueRDh3UlXUxr8xafcvkxR7iWZZW5dqT9BCBnW1YZ78sHL0LIXm5i
	 pj14+AK4yc8RsW1GQ95YJvPfl1Jrumr3Eh9hZ0dPj+P90Niq/c2AHW9XDLlA0s6Ifl
	 d7/zhyXVPHpdA==
Date: Fri, 18 Dec 2026 07:22:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Andreas Kemnade <andreas@kemnade.info>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, 
	devicetree@vger.kernel.org, mkorpershoek@kernel.org, Frank.Li@nxp.com, 
	linux-input@vger.kernel.org, clamor95@gmail.com, robh@kernel.org
Subject: Re: [PATCH v2] dt-bindings: input: touchscreen: tsc2007: allow
 standard properties
Message-ID: <20261218-ordinary-crow-of-acceptance-dcefec@quoll>
References: <20261216080848.1381645-1-andreas@kemnade.info>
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
In-Reply-To: <20261216080848.1381645-1-andreas@kemnade.info>


On Wed, 16 Dec 2026 09:08:48 +0100, Andreas Kemnade wrote:
> Standard properties are required to describe the x/y range of measured
> values, So allow them.
> 
> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> ---
> Changes in v2:
> - improved commit message
> 
>  .../devicetree/bindings/input/touchscreen/ti,tsc2007.yaml    | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




