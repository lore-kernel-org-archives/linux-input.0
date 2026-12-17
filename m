Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518712;
	b=jGFEy+31DP5HmAMIhTPyf34vA3IShxIaihAFRsTUObo60jVOmg5Gcn2uUeHHM1EOBSev
	 wCIW7F4OYiLQ1DoZJ1ZVRxANXUa6Q7bH6smU2qFe5wLIjhXXoRI7LDrUwQ5g2TVp+z7wL
	 IN0Qg2Ei3klS5H+DHxtVE1W8QxFH3toPfyAH8YPs1BVbnebUD2+vAK8xuMM5IhVGegyLb
	 0jIwqhuiOSxEiskQPpGZ4HX5mSvC+rEU2DNQFL732gJWGf5o7ciV7EOJCkQyDXeljp3Tu
	 DMF1riLB+/y7HTZnugbDLHA/S4rAZajB/jAOOme2is1DV8+XcGJeBSzxIODlnxfsfUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518712;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=1UX0KsEjXcJEB7GlRYvrOIH/nZ+UcHeX8/eTfHjkUo4=;
	b=V4eD1VInzy3rd2kxoJqnGwvmSKhJpz0aHsxrIfC7t98+Nz6KYV9t5siq3svvuAiO3dOn
	 JOGkHb3Rjum18SqclU46rAvBjtGG4PCVFxpSlJhOLqML1G1vGUm4sTWf1CcS1JYdXBBvx
	 8VG+F/AWcdOaSqeH2EmY8v9oX9HzlrcrLj/zG6kesIft2ysxCWvL9oGIKT3lnh4Aq0cu/
	 dM2VwlhabjZoAYQ606VGvkfL4YhmuD6yIT0O/IkTIyYPUGzlb0wa+YmvppsZ9lZgSwL/9
	 DBg+SL6A85vPh+LjaXrhNAniponkeLHaucNnZ0xcdH+xgwpZXWorUoJ3R6ZSZtmrAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/loMEYD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C612606A329;
	Thu, 17 Dec 2026 14:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/loMEYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1401F00936;
	Thu, 17 Dec 2026 14:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518712;
	bh=1UX0KsEjXcJEB7GlRYvrOIH/nZ+UcHeX8/eTfHjkUo4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=A/loMEYD5GpHBCZrL2z/gdPkgryEyzsRG0Ve6FJfaL9aDemlYTZm92yERhxj5yh9F
	 3DcxxxbeQhI4CnIB9cknp8SfpvBkj0+auOxbskMw/WTqig164dXX0nFYGc2OnvIOJ0
	 5U+e1Zi9WnZ2BvFrKwGL3xtNPWVC5arEBCNFaZpJPdvU2LlVEUrYF3lYhhaxSc60Td
	 YsavGlCaYbrW/gUgZlz1r+4pG/pkzGXF1uEgCktF3M1jco78a50k0eHiHaRZOeyO1B
	 /D3TEuhriToVUw6WLPOl8sJ0Nn6wZVuez4NsJRGUqeVMqYAL+ne/ZQgnXRSZ78HnN0
	 N6B9XR4LpCERg==
Date: Thu, 17 Dec 2026 15:45:09 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Even Xu <even.xu@intel.com>
cc: bentiss@kernel.org, srinivas.pandruvada@linux.intel.com, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Fix THC Wake-on-Touch Dependency Issue
In-Reply-To: <20261217023610.1419268-1-even.xu@intel.com>
Message-ID: <s784nsn2-06pq-8803-104n-s3868073o26o@xreary.bet>
References: <20261217023610.1419268-1-even.xu@intel.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 17 Dec 2026, Even Xu wrote:

> The THC Wake-on-Touch feature depends on the wake GPIO providing
> interrupt functionality. In rare cases, the THC driver may be probed
> before the pinctrl driver is loaded. The wake GPIO lookup then fails,
> leaving Wake-on-Touch unavailable even after the pinctrl driver becomes
> available.
> 
> This patch set checks the wake GPIO lookup result to distinguish an
> unavailable GPIO provider from a system with no wake GPIO resource.
> If the provider is not ready, the driver returns -EPROBE_DEFER so the
> kernel can retry probing later to let Wake-on-Touch function working
> properly. In other cases, the driver logs a warning that Wake-on-Touch
> is unavailable because the GPIO resource could not be found.
> 
> Even Xu (2):
>   HID: Intel-thc-hid: Intel-thc: Change thc_wot_config() to return
>     -EPROBE_DEFER
>   HID: Intel-thc-hid: Defer probe until the wake GPIO is ready
> 
>  .../intel-quicki2c/pci-quicki2c.c             | 10 ++++---
>  .../intel-quickspi/pci-quickspi.c             | 10 ++++---
>  .../intel-thc-hid/intel-thc/intel-thc-wot.c   | 29 +++++++++++++------
>  .../intel-thc-hid/intel-thc/intel-thc-wot.h   |  2 +-
>  4 files changed, 33 insertions(+), 18 deletions(-)

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

