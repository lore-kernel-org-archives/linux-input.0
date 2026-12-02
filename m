Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224965;
	b=4gZdUBWPeeOlHfo1lNSu/3DLlRe8gnKzEP1Otgxt6gok439h2hn70A9yp5pCkRsapwYS
	 +BhWWnv6k4Bl8uhQgsEuojhjMn8g1IaZU5cMg7ODNDUCryiycXMNHu4/JtkBHASSjMUP7
	 so2ETqQaIIkDZyIuc//KNxhplZlHscfH4AuLmQ90h5umqLfncCAqbWCxzoutNOmCnw0wL
	 SIhHdXVALsa83voC7+q/60Z2oyTdo1wzF9YmzN/CaxgmBE3ICO5QyMwhTGnPPlOO3H5ZL
	 uljTy2N9J1DVCS/hEru7FnrizhmT2S8zg9bs3oHCIJHpPiT1sBsnRC0+HkKpIQDLwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224965;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9rGnr8/3WD7ZzOisNLZqWZn81MMC9nIXSnV2RQz/3FY=;
	b=d46hKwqxLjxGWPXMNGHLGps5ZGwcQpwzuKNB3qemqHFUAmOB+tJhTmK/Gxf7zoWzl6FH
	 /iq+5S18bwjN0tzVDmQDTsDfYB1s7s/Ax1XvYGFfQ+l7/Fu+s1iuDzkCJR/qNfwfvqOKO
	 9ir/LyuBUw4RHfsuskZtUkUsry9z20QOI3DqqbYlqIJXAGh7IZsjdVKq1/EL6vzEm/Bxc
	 50kFCrOmceEnWFRyNo+e7SOjWZ+Efa5bf1NDJOPhYqfzdhTFq/EMAFGmQFQiGQMfP9tHJ
	 LMGawIZIDpNmvx4Q/6Hh6uFvx7V+kGFJ0QDMS2ErGTQkhpmAzKKGUTf+OQbYIG6FaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGODQAWx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0F2606A336;
	Wed,  2 Dec 2026 15:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eGODQAWx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA5F1F0089B;
	Wed,  2 Dec 2026 15:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796224964;
	bh=9rGnr8/3WD7ZzOisNLZqWZn81MMC9nIXSnV2RQz/3FY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eGODQAWxwGEeWpO0IjzhkyODLJ18N22nLF5XRF8qE4ARVL2LhPTMBJM9+IY5nef6R
	 1d9qHSmsLnoDL4O38gSw0RkuzmJqC8B71s3fq9A1lFzxmY5qxO4Hs4gwSzvtRE+fw7
	 ugOwyU6cQhwEHvrH6S05tIA+erqkLef50WdpgDN2NrbDvWIeHf4MmaCyZ1Ru43msjU
	 2Uam8u5uybFVY48C906CBtYvMJ8fdWpFX/da7DnH3Yfko4hI8ocazQ+4cepNvjPvIZ
	 0Lug1qXT/qtc9MdogtGWT1JT/XNHc7veOcVI4/2QIpWynHnHQ0OZk59wUXC57Q9ZNw
	 MUTN+LsFHqmzA==
Date: Wed, 2 Dec 2026 09:22:42 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org, linux-iio@vger.kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Andy Shevchenko <andy@kernel.org>, linux-serial@vger.kernel.org,
	Jiri Slaby <jirislaby@kernel.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: update maintainer email address
Message-ID: <179622491269.2712130.3635658374186759619.robh@kernel.org>
References: <20261130144215.1018106-1-hugo@hugovil.com>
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
In-Reply-To: <20261130144215.1018106-1-hugo@hugovil.com>


On Mon, 30 Nov 2026 09:42:06 -0500, Hugo Villeneuve wrote:
> I no longer work for dimonoff, hvilleneuve@dimonoff.com corporate address
> will be deactivated on november 27, so switch to my private address.
> 
> Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>
> ---
>  Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml       | 2 +-
>  .../devicetree/bindings/input/gpio-charlieplex-keypad.yaml      | 2 +-
>  Documentation/devicetree/bindings/serial/maxim,max310x.yaml     | 2 +-
>  Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml     | 2 +-
>  4 files changed, 4 insertions(+), 4 deletions(-)
> 

Applied, thanks!
