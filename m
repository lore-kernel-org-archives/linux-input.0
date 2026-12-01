Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125875;
	b=jHBFm/TWeKXXB8V7FRpFHLL7SZeO71FnZm+oWOHyIZtRntS5oeH/MY79eC0nkavSTp10
	 FVA9PO69yXrT5e+R+IBZkZIAVfpJJkqkJZ9SnflGZPzhjstwIz77z81ezQvUqCzFvCkPk
	 Jlvx70t2EFwcoa00Lf+ruKugiNJoO2Y4ucn4RyuDfGVau+7AGWamOnC9gNrs0SJv18khF
	 5W2qnX54NfcSKkKgVV3rlQxKh+8tvyaFCuvDXoARsF1Lvnp25nOBsjW7LzAkG2P5tix9e
	 dDDr2mCCPkIo4G9joe9WAGPc7aZl1uxxhzRvwv/qtvKGZeA8LtDV8s0DPGFUvBbRviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125875;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=le5Z4mxL7VK13EzVBbLeu0bDovcHRHoAUfRNJipCKys=;
	b=cl7sd/d4MLiBdoo9mA3rlczlO/Er+8wb2GpPZycTrOq9JB7PAU41rIl0WXxrAhAaKNHK
	 aaGyW04PIiOeZcCqr0GJGig+8YaFBmXimX64ASX/9dBa2+InfiHnSGEzvIGRQqHc74nh/
	 p5dk3QwUlBRzVZDYwBJ1agfSlO/to6gMrPerMv2ReviDwl+5VJdxCrfNjbHpzLpXIZ3nS
	 pMYdsmt6d8IIn6vr/Ez5tW8KzRHGXSAETsQiDwVBoDNJVyxQ5bLQel4OT4DaPOg8UPPGU
	 atk8IUdfUVn2CQJ0XskifAgCmgxuxXa9pqETBGNMDFtJnr4YzJwE5vVNQJh455svnjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmrwu+xj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E16D606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 11:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qmrwu+xj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9701F00893;
	Tue,  1 Dec 2026 11:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125875;
	bh=le5Z4mxL7VK13EzVBbLeu0bDovcHRHoAUfRNJipCKys=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Qmrwu+xjif2Ip7eL8q+XtXHRAxYpmc65cqyad5JaKrRepA41DNLPcZ846JfcU8EQG
	 8SSdIXwn0elQYHE71AQ5ofnuB3SgqEs0yIkdJDWxKwZ87aMjfXl+3MFeR1Q3G+qScO
	 Xe6Ck5u+wHpl3DdlnXavtf3YcBIgk+Oku570pSodkEkN+ZKvm13DUUejzHc1+4waca
	 6JDfpsVODB4//J2bbUeHEr3fIuRBtXTQO8Tjkocgndhw3nwEjWt+hfykWlhcU1ca0R
	 5Aw1zVj/kLvau5PpNnk9Bh7eN1mN7/4Wgbli/j/STZt2kALLZjoDJlsWfMWNyRuopa
	 Yher0lpa9wsrw==
Date: Tue, 1 Dec 2026 12:51:12 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Matt Ervin <matt@impsoftware.org>
cc: linux-input@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH] HID: i2c-hid: reset Synaptics SYNA32A4 on resume
In-Reply-To: <20261010211743.175600-1-matt@impsoftware.org>
Message-ID: <171rqs9r-nq3q-624n-7n77-89qn93qn0485@xreary.bet>
References: <20261010211743.175600-1-matt@impsoftware.org>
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

On Sat, 10 Oct 2026, Matt Ervin wrote:

> On the HP OMEN Laptop 15-ek0xxx (board 878B), the Synaptics SYNA32A4
> touchpad (06CB:CE17, hid-multitouch via i2c_hid_acpi) is quiet before
> suspend but starts asserting its interrupt continuously within a few
> seconds of resuming, at a steady ~590 interrupts/s, while producing no
> input events. The storm does not stop on its own; it persists until the
> device is reset.
> 
> The pad sits behind i2c_designware.1, which shares its IRQ with idma64
> and snd_hda_intel, so each spurious report also costs ~58 interrupts on
> the shared line:
> 
>   irq17 (i2c_designware.1): 33968/s   irq63 (SYNA32A4:00): 588/s
>   irq17 (i2c_designware.1): 34116/s   irq63 (SYNA32A4:00): 588/s
> 
> That keeps CPU0 at ~40% hardirq and denies it deep C-states, measured
> as 3.5x less C3 residency than a sibling core. Unbinding and rebinding
> the i2c_hid_acpi driver, which resets the device, takes both rates to
> zero and the touchpad keeps working normally afterwards.
> 
> This is the same failure mode that I2C_HID_QUIRK_RESET_ON_RESUME was
> added for in commit 538f67407e2c ("HID: i2c-hid: reset Synaptics
> SYNA2393 on resume"): spurious interrupts after resume until the device
> is reset. Add the SYNA32A4 to the quirk table so it is reset on resume.
> 
> Tested on a 7.2.8 kernel with this change applied to the i2c-hid module:
> with the stock module a suspend/resume cycle brought the touchpad IRQ to
> 585/s within ten seconds of resume; with the quirk, two consecutive
> suspend/resume cycles stayed at 0/s and the touchpad kept working.
> 
> Signed-off-by: Matt Ervin <matt@impsoftware.org>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

