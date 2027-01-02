Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902192;
	b=jHxTBSuGA8SFGOmD2IbGru1sqb6MwH9y9+bXPIHHQDF370BV4G5F9aRnQ5Jtmg24NfKO
	 FyZ0QZO3tDpelGzM2mE5gHIA8DaB54BSjGXLzq2BaJ/nkGLl2YorCuyeSTNhVEo9b9Ugd
	 OYgzYgPURVm4Z9hFwvLSC69Cn1jFpTcuMStMCaEqn8dAEN+z3KPBbC8NQuWNTjIFEWDJX
	 ahJonNnDmbMPufBgb4yaN6njmKbaznOofHLOLIkiDDlRrYA94R6lgW0UCGhxroqheQZ5U
	 mhsn8ymL041xeEbHJ53Vi/gmkfZHw7NTZE6WhptlEypthzeGZbObD91OtoF8khR7WDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902192;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Hon5celNVBOUQtKtnDF9Y25PqXODmXer5WuUAHjllcs=;
	b=Vkt9Fti+r1FGu4QZm+Vo68sbDFipCxmRgWUQ5I1cVy30U1JiFmZGjvap+EN+srqMrhB2
	 MUsLc+b6ZTd0rPhkCGIk+OjTB4RNzKjrbRWuFc6s6g4iE3KqoXRbk+Y9LsrbporUDU7Qn
	 5rCLj9gw7xYFvE011NJtbEQUh4D/QDWWxxRhXDNfsfG8mkQ+mAU4kAlsVbwvgL2H+Xs61
	 MgHzpjZfeIeP9jQefPkViHpCqU1SelF7Z1dIOvfJNXF36D6jGWguUuRpe2Ej6KCrQMA58
	 UVGZHkLAf+3HhKMiC4ePIhRVWzrmOCwaVVC1VzACi62kx1WZsTtz4P13HzP6klSzu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2onOIxf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500F6606A31F;
	Sat,  2 Jan 2027 15:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2onOIxf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23C0D1F000D0;
	Sat,  2 Jan 2027 15:03:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798902191;
	bh=Hon5celNVBOUQtKtnDF9Y25PqXODmXer5WuUAHjllcs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=R2onOIxfuE3QURSyoZGXbU73eyEsuHUA1wjKSLAho/QqTJIXViHpW6CBDF0soZcdj
	 E7EZqONFTcA2iWqEh7zwQnP5WFpRl7M1/J200j8l3avdJEIVksWUmZQLcXHt6v+S+7
	 IXqMYkZGcyr/i6YeSmZamVWEdIDRIGwOFI3smRxge7shUtlrDy8l5JhvRy+vpyOJq1
	 julCmzdxsOBwZ+EkpOpB0NIyaayrYpvKfLXGDKw3N14st25P1CyTNj3GJa5xc95HPN
	 TYk2a4AHhmQGMnByImbi9NmNlL87V5FXckileW2y8Tnmowsg8ZK92a6hJLZT3bqPOk
	 Zj66wLxv0qfEQ==
Date: Sat, 2 Jan 2027 15:03:04 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/5] iio: light: hid-sensor-prox: Expose presence as
 IIO event with threshold controls
Message-ID: <20270102150304.40148dc5@jic23-hlaptop>
In-Reply-To: <20270101141939.61434-6-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
	<20270101141939.61434-6-ardox@axos-project.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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
Content-Transfer-Encoding: 7bit

On Fri,  1 Jan 2027 15:19:39 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> On some HID Human Presence Detection (HPD) sensors (such as the
> Shinetech ASUS HPD sensor), presence detection transitions depend on
> configuring the HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW feature, which
> firmware resets to 0 on cold boot and after system resume.
> 
> Rather than hardcoding a default threshold in the kernel, expose human
> presence transitions as standard IIO threshold events
> (IIO_EV_TYPE_THRESH / IIO_EV_DIR_EITHER) on the presence channel with
> userspace enable and threshold value controls (read/write_event_config
> and read/write_event_value), validated against the device's min/max and
> logical bounds. Cache any userspace-configured threshold and restore it
> across system and runtime PM resume cycles.

In previous discussion you mentioned that it supported reporting up to 
3 humans being present.  How does that work with just the one channel?


