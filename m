Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661947;
	b=pQ4D/Ip+nrymR8P5fHEgV5w8bSSdUfru1MTLrvFcraZOU52HfBUkQJxRrh7y7YwvEAss
	 pbZ+q5MrNxIRlzP0IErGCrQXy5HeHbfYl+UOKeCyqZS/MZcCM0G1+Lqwie3Rjm02sWLUm
	 ZhFieKJr7tefG+nG/lnjLFsZEflALASIC+8FCC2BspPz44jiWfxuaPUpXDm0/GrbYoMu2
	 8IzycZQmmAuOwRpOnImGaCCEMmoE19ck0lCcvo5bdoUf5zuoukSQYDam6MECi8loYgJuj
	 Ow0xkQJa9hWe+IRs330W1s1xjP7Nt+YNwcEB0vN0zuuOr+4bjPqhqwLY+DvNfasBiYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661947;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rwc5MT3wezNX1zi5/tKva8RAuj5HlnepibzsZfyhiis=;
	b=k2JgZilpU5dpYvp1JNaBLxvRfXbZm57BGuJtpxH9v+4JO+ZlY6HJRwfhE/unJwNaMdSH
	 3EnjIW1gTmRvkt+H7jNTgrwjRBpd2J/0tsaCjcdpg+lBerbbq8JHRaRR3NyJOsQWYgDf+
	 +Jsmq1dNDVmltbohu297zhFiyxtt5r9709598FkjyyORai3fhGtPcMsj05QjIzvvE2vVD
	 aPvO7fdg92yjs8SIBIVzSvI+wdfVZm3HINPQ/SKCmpZOQpSv8aCcPz2v2ICxfnFnJoUVE
	 9X+rD7tBiILrZoLCfr6+Ja6Os34kKcgZtLjSl2SQ36fPUcJjaixAESMnslk8NKB5GSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7HiKXvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F39606A31D;
	Mon,  7 Dec 2026 16:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7HiKXvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916121F00A07;
	Mon,  7 Dec 2026 16:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661946;
	bh=Rwc5MT3wezNX1zi5/tKva8RAuj5HlnepibzsZfyhiis=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O7HiKXvUzhdQ3aU7x32mw2v5/Aaxga+dg5cGjrt89W3iEjdq5eBsOQCFQLs6aQimE
	 NQzPsh8E9Wrzp7NsX42C2Zf1LRVRkomcqzxMC3sqElZwoG1VKslyURtGQ4XQ/43Kwy
	 1LyHSAeev4Ach6vn41VKRJWSVSUtYIczFLiSFKgIEHNRjWO8el6sfgw6vUdbsqLmUm
	 Cq4QxWUVmEkXkX/J3U6ycwrb0WX7GUccZtkJ58s2IPHDHIfvxUrFVtg3N6F6SaPLo4
	 mHxnA/6r7jhbx0kutnLbd4lVzgnBSFW/2qnGODQ6IaNKd+BpxIkSZqludBRLh1NMOo
	 nXnWG+8lAzpKA==
Date: Mon, 7 Dec 2026 10:45:44 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Abdur Rofik <rofikcoga@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	dri-devel@lists.freedesktop.org,
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v6 4/6] dt-bindings: input: touchscreen: add LG SW42902
Message-ID: <179666194432.980222.16157092104194349871.robh@kernel.org>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
 <20261125032802.8460-5-rofikcoga@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261125032802.8460-5-rofikcoga@gmail.com>


On Wed, 25 Nov 2026 04:28:00 +0100, Abdur Rofik wrote:
> Document the LG SW42902 I2C touchscreen controller, including
> its interrupt, reset GPIO, power supplies, and panel touch properties.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
>  MAINTAINERS                                   |  6 ++
>  2 files changed, 78 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

