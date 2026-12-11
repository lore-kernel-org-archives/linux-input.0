Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979258;
	b=Vi8H36pSklPujU/HjnjDslBgzR0tdMSZdadJSJ+tKfEqESgAO8Q8NKfXFHOe+4A+uTM1
	 oAGIS0HPxmR6T5gEcemE6upUTKRP2LT1LEMO+Hj8Lk4c9BcSzOfBP6ZGg4OkT4+zoRV2Y
	 J8X4MYVRTRmzOnR1BhAHkq/yWNrTIfvnG3lPDNTpGp/lgo64Gzfvl409EZlclBx31kzo9
	 jjTSpw8N5y47+edejgAKH9KvQ2TIy5PkFIsV9zpATZczdXlk2HAOZ22zJRP/Ii9wyzzzi
	 OWh66A42r6Z+HN+MXCLMZPs2azThrtDPYFF31TrghTTKKO321J/JuhzLJlMKPUzFDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979258;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fyN2xjsqyqlXRGRIVoV3RApV053l2H+1VNIna2Rlyp8=;
	b=3FEYAw4M05zqgc3cQfbdxi9wH+dftEOccYSLYjUdmoKwn7m8rGBrWHPMSswYp3G8vxp/
	 4fRPYK1omnxSSED+cvRL9CDysK/INvVqA2DkRpPSHY7RcSKEcP4qk5mVmoz+Y8cxcmkmP
	 +UYNfmixXbZ/ORfEidAemiLKNi6hOfcpEbp657RhWyT1t2TMClgD++w3TF8tOzZDA0kVw
	 kWXtJP2sCgI81QqaJPLbKYYqvGYEh+aIwa12V26b3dYZXpgTCWg9xcSFcqQOs3fpZ9ig5
	 racFLEtQsHuUqm5g8lbNtJHxICb1wQEYCyOjN3tQDL2Yh8M5YUw47it9TWqTEgLUWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSqqwXGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94B7606A693;
	Fri, 11 Dec 2026 08:54:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSqqwXGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0B2F1F00A07;
	Fri, 11 Dec 2026 08:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979258;
	bh=fyN2xjsqyqlXRGRIVoV3RApV053l2H+1VNIna2Rlyp8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OSqqwXGZXT1Oi/VBYLi9sMX7/n8eQqlQEJiMHRNPPa9uGxTu5GncECDXTGhMRvcYm
	 VK+4LZUL2QCsoV77WoOPT4eW8/fh5gJw5qS8oKtQGiL2SRof1poxdxovd53OulEaJ/
	 8RslrlvqdplR2GtCur28G2+bwG4/e3g41k6mBiisvrlKYFEQHSCpr0uELxhrJALMdJ
	 6eyTXPb67OX7WWRuhs8ehT5r0O+/hU4XEiq+WxLJlg59PtDNNvCghD1WepDjP/mJak
	 Em4nh0pz79c27PvWQVuiWXVy8TiOazAUBchAU0BUZrTCzf1UB6KBvfay2KkFIr2TqM
	 c17xtVsJqdc9A==
Date: Fri, 11 Dec 2026 08:54:10 +0000
From: Lee Jones <lee@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	Filipe =?iso-8859-1?Q?La=EDns?= <lains@riseup.net>,
	Bastien Nocera <hadess@hadess.net>,
	Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Viresh Kumar <vireshk@kernel.org>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Kwok Kin Ming <kenkinming2002@gmail.com>,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org, greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev, bpf@vger.kernel.org,
	stable@vger.kernel.org, Jiri Kosina <jkosina@suse.com>,
	Peter Korsgaard <peter@korsgaard.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
Message-ID: <20261211085410.GF49569@kernel.org>
References: <87tsklwiek.fsf@dell.be.48ers.dk>
 <2026-12-10-1-daily-reply-0008@kernel.org>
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
In-Reply-To: <2026-12-10-1-daily-reply-0008@kernel.org>

On Thu, 10 Dec 2026, Sasha Levin wrote:

> > hid-generic 0003:0600:01CA.002D: Event data for report 125 was too short (1023 vs 31)
> >
> > On Debian 13 (v6.12.121) but NOT on Ubuntu 7.0.0-43 (which is 7.0.14
> > based).
> >
> > Any ideas?
> 
> On 6.12, 6.6 and 6.1 the two HID fixes landed in the reverse order.
> The June backport of
> 2c85c61d1332 ("HID: pass the buffer size to hid_report_raw_event")
> went in first and kept the memset() of short reports. Then the October
> backport of
> 0a3fe972a7cb ("HID: core: Mitigate potential OOB by removing bogus memset()")
> (6.12.114, 6.6.160, 6.1.191) replaced that block with the hard -EINVAL
> reject again. So hid_report_raw_event() on those trees drops short
> reports that mainline, 7.3 and 6.18 still zero-pad, which is what you
> are seeing.
> 
> Lee, Benjamin: could one of you send a fix-up for 6.12, 6.6 and 6.1
> that brings hid_report_raw_event() back in line with mainline?

Since Benjamin is the author, I'll let them have a go.

I'll do it if Benjamin is busy.

-- 
Lee Jones
