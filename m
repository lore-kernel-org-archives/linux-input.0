Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126403;
	b=GN0C+0Uph6nl2m/mFNwgi0RiGbemvdjb8d9EvXqy9n9WwR6Mfnetcu98OD1OEgqITpwz
	 Fl4YI59EgBUK9/0zOEYcKVizsqJ+BWIZrTdKP6BlpXVCuYY60xosR299TnRXX5vVsA6ev
	 CVYsC8BI/kxQZRYSe2cbJAiNP4HWm5/RgUl9gor/SLRChggYdgO/9pIYUUi/7y6+QmgUN
	 vsfHCqfn73SsWs4Nqopkk+0CPoOPyKijMhjk2nxL9ZzVAtnJGGK28rihaEFzbIdn4cbzi
	 +AUPEh1oosP0xh9hrhPRLOopt9Aoj/MdfsHe1G8x0VUfUn4KwfCROcSTyVOxcncYdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126403;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=bqcccTUiNU+VWuIcRmAbXokOi6kFRE+y4vJv1Qi6SS4=;
	b=FGtXFz4eMSF5xgf3afwNyEhE5XSYZlhVuh7u+vtmSiVLPPBPmJ8qarC5IZqTcoKBGNxK
	 VliK5iEWq/HjK+HQ40nDILcp0oghT3kJttHhROi5k+Sl9WLGQ4Yp8FHG6k94BFVKvi3+7
	 X6v/cWTTHkaIG4nCtvLJ8dQM1j9RoDDrToyUF48RGgvrNliDfvVhYroJEBB4/qQJu1FJI
	 mrNibEpXcpnXjqsfYEarcL63zgCwDJ9X0UlC6wv1hufQ+CVl6aFHSV6Dr32h+UW8QFVNl
	 q4JqUVtzue0doTbq3at3gmPuS3oZl26dokE9BS21MZRFP1puWiU4Q/ocHS+LKBfQ0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os8146yP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF70606A32A;
	Tue,  1 Dec 2026 12:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Os8146yP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B1C1F0092C;
	Tue,  1 Dec 2026 12:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126403;
	bh=bqcccTUiNU+VWuIcRmAbXokOi6kFRE+y4vJv1Qi6SS4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Os8146yP6NZA3nymZsi0ORx1ERgtW/i3J8ktUcZEO4PcDiRKtVGN0FX2ED2gB0zG+
	 opxLAG2gwn5S4cxS51AsbIZ9xb7xonW837PyEzHhdcxbGAayF8AIpDFRbd7ilR0OfO
	 JjaLsmX8yd7lsFyngVZDax3bHllTL+eDo316hviU9KC8dI2vqMexOrPlzOOi+zff2j
	 J82LWh4wwn1Ez4G9sn7bnu3ecLr/nOP1YfSpHjblxiNVIjnOcQQ8iH8PimrnSP4vJp
	 HbHH2yG3uLezT31QhoxPAXPJb3qwhPF1SwplMzaRMW+KjubMTxTDLi+1hGLaoF70OL
	 /JnQFtarts3uA==
Date: Tue, 1 Dec 2026 13:00:00 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jiale Yao <yaojiale02@163.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Charles Wang <charles.goodix@gmail.com>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] HID: goodix: validate coordinate package length
In-Reply-To: <20261028050901.139292-1-yaojiale02@163.com>
Message-ID: <395pp860-0pop-7410-033r-sp9pr733s6p6@xreary.bet>
References: <20261028050901.139292-1-yaojiale02@163.com>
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

On Wed, 28 Oct 2026, Jiale Yao wrote:

> The coordinate package length comes from the device.  goodix_hid_irq()
> checks only that it contains the length field before passing the
> remaining length to hid_input_report().  A package length larger than
> the fixed coordinate buffer therefore makes the HID core read beyond
> the data fetched from the device.
> 
> Reject coordinate packages whose declared length exceeds the coordinate
> buffer.
> 
> Fixes: 75e16c8ce283 ("HID: hid-goodix: Add Goodix HID-over-SPI driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiale Yao <yaojiale02@163.com>

Charles, could we please get our Ack on this patch?

Thanks,

-- 
Jiri Kosina
SUSE Labs

