Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894291;
	b=UgMRLFNwSHIMdP7UMc7e29UhOWWfjf7Nl6iYBI/OJ2cXz8dCCKjyqbPcRuat5Mp029FH
	 AwY/pKfYldNZnohTtJeJntR8gqPV2MZv28HpujxEadr1Z4aiab7tnggekb6J/wJCYAhKt
	 qrsG7ZFBprsukyKgbrqu3sfC5Ln1RaWmde1Luf7FnbrQmPCFsQvTIAGLu6K0a2Vo7IprW
	 E3YJVtA8F2SP4x4PT2aOm+MEWxhLdADb20JK9Mt9cBDsqX0ZIuapMZlcCjAnhc7fq9CGD
	 NHXxpjXqCnn/Qyg6zTnGFngN4pUWrxLnWq7befh+D/DymnXrLeHOAkkxFdLoPsUEx5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894291;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eV60kEuBJzfiR5aO/ipU6xk9Y+K6HBaxWGzSdEtfQbg=;
	b=YcCsVIUCHAdQW+1mRp3fLBgftt6pjdQdavPjcuGqOTciXg9iCY0QyiQ/zX9BbXn5cnga
	 KMJMU+TgXbAtyMVg05/7D9DDO9m2fsfhG8uoLEcNcJxhtyRdkvOPGcNxyIlbqHusOUbhz
	 mbcrhVGOHtnt3tzhmkHO7WlGh0lPnVYiry2PV5U/pY/MVbDd2yzp9H+wlNnJBNjdTDyVg
	 ovUiSx0gTqWz1zRXKOoQiSHN39PWIM6+BGVWeL6sdizj4ikg6lUQGV1zs9aIx6CHBkCOx
	 6qAUezpUW24YNlX9zadnJTAcmZt78r7lRf5/s8pkMrI5xLZsZcDNdHs5YE4s/Tb8j6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNbHa5x7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD06606A31A;
	Thu, 10 Dec 2026 09:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZNbHa5x7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B7C1F0092B;
	Thu, 10 Dec 2026 09:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894291;
	bh=eV60kEuBJzfiR5aO/ipU6xk9Y+K6HBaxWGzSdEtfQbg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZNbHa5x7UZ/87H5lRWJ7Xg5nTDTCt3KGPbnL/+bU5h2ISjH4zpXFCiUILnnxQ4J/x
	 IGGxJXPLEmXNzRfWM/kH7m84UGtvpprWsZGSHCgiqnW4qhy3cjuBSHVXTrSPNbS2Wx
	 p62WJHR4iFMMvU+xnu1LdxbTf1Ejxgc67cQHULOoLxHiM00NfLMHk4WyNIKbCNGgeE
	 xsn3xezM9q8f4OhbRsEh0mwviHI2F/H3vrSWEtYf+si+2oaxlyk0AFQP2rUi0cflg6
	 Uvw8SOh/L9cuHb235VdcLiYEwbgMtrdtE5ta5MD8GSjlT4eCVq0qSSVlqkzg2l2IiH
	 /XNtIIMwr5Jrw==
Date: Thu, 10 Dec 2026 09:18:03 +0000
From: Lee Jones <lee@kernel.org>
To: Peter Korsgaard <peter@korsgaard.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	Filipe =?iso-8859-1?Q?La=EDns?= <lains@riseup.net>,
	Bastien Nocera <hadess@hadess.net>,
	Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Viresh Kumar <vireshk@kernel.org>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Kwok Kin Ming <kenkinming2002@gmail.com>,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org, greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev, bpf@vger.kernel.org,
	stable@vger.kernel.org, Jiri Kosina <jkosina@suse.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
Message-ID: <20261210091803.GX12361@kernel.org>
References: <20260601083642.908433-1-lee@kernel.org>
 <20260601083642.908433-3-lee@kernel.org>
 <877bhhy1tg.fsf@dell.be.48ers.dk>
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
In-Reply-To: <877bhhy1tg.fsf@dell.be.48ers.dk>

On Thu, 10 Dec 2026, Peter Korsgaard wrote:

> >>>>> "Lee" == Lee Jones <lee@kernel.org> writes:
> 
>  > From: Benjamin Tissoires <bentiss@kernel.org>
>  > [ Upstream commit 206342541fc887ae919774a43942dc883161fece ]
> 
>  > hid_input_report() is used in too many places to have a commit that
>  > doesn't cross subsystem borders. Instead of changing the API, introduce
>  > a new one when things matters in the transport layers:
>  > - usbhid
>  > - i2chid
> 
>  > This effectively revert to the old behavior for those two transport
>  > layers.
> 
>  > Fixes: 0a3fe972a7cb ("HID: core: Mitigate potential OOB by removing
>  > bogus memset()")
>  > Cc: stable@vger.kernel.org
>  > Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
>  > Signed-off-by: Jiri Kosina <jkosina@suse.com>
>  > Signed-off-by: Sasha Levin <sashal@kernel.org>
>  > (cherry picked from commit 301338b8edadc67a42b1c86add975091e66768d9)
>  > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> What happened to this? I do not see it in linux-6.12.y yet, and without
> this USB HID devices sending reports shorter than their report
> descriptors are broken since commit 0a3fe972a7 ("HID: core: Mitigate
> potential OOB by removing bogus memset()") was backported (in v6.12.114).
> 
> Same for linux-6.6.y since v6.6.160.

How are you looking?  I see it everywhere.

stable/linux-5.10.y:
abfa3cf28939 HID: core: introduce hid_safe_input_report()

stable/linux-5.15.y:
5c52dd431609 HID: core: introduce hid_safe_input_report()

stable/linux-6.1.y:
13d6e8c6211d HID: core: introduce hid_safe_input_report()

stable/linux-6.6.y:
b9d2deecddae HID: core: introduce hid_safe_input_report()

stable/linux-6.12.y:
a9527c32cc9d HID: core: introduce hid_safe_input_report()

stable/linux-6.18.y:
301338b8edad HID: core: introduce hid_safe_input_report()

-- 
Lee Jones
