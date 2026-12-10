Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898307;
	b=sp5Ieg7w1m99QUEFnvgb5U225Vm8sm2dnhq4vQlkHdH++wT1hs3pzhMNv6dOw01j25Tv
	 x+Jaoaznwgo8QmVHV9KA1w29tKybNk1zEj/QWtb0aWDvQqlFe7B6d95QvhyZdZe1U3G/f
	 lw1j76k8nNMDuRDUv0rU2HWk1QDTgMsHHL95uhDoNF1WO3c72C6Dh/Nu6yuH1tuIZjPJX
	 83rpwK9qzsk9z3gLUPGwtrLJusfUuyXwafEIIkImJgBgoCHp7GQg7ksr15zMtxzs5YipG
	 9O8M490tUxP4HUOtvleNd9kynac7AcDXT0ewz5w5wFXMkIPBP+Q4PSeAZOMdV+keVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EgOu7ipQYsOjXzcPm6TLJHfa7gtLvWtmiL9GC9knN9w=;
	b=XX1s7qGoIqePCc3SswhAc3wEE23npnBk+1/XNIRBHp6ACyS+thSdAOKpxPHhTyFstRpJ
	 lvaekajML0DmfyhIKpSzM4L+Af+vjNJ1ha5KGpdKU74ruHwyzXCohQAcz499BSqdL+/A3
	 TWf9PNWaO0NtNBDhPBDkU5IiVSrWUz3Od00JNTiom+IOb6vDoiDHv3l05CTHN+lgWNvHO
	 rqOxcTOzIzWhRRtuvYKJxgm6tep5/fpEZJ17LhQU3adeLHXGFym4Z0Q+ZZXIc3mbD/dug
	 mKNUuOAlu12VgFg1pqvQH+jUimBUYV72VOjyyyOA5VHJ219snhMe9kZd5gNOXZUg4xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRBz1zBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A47D606A33B;
	Thu, 10 Dec 2026 10:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRBz1zBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 274E01F0092B;
	Thu, 10 Dec 2026 10:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796898307;
	bh=EgOu7ipQYsOjXzcPm6TLJHfa7gtLvWtmiL9GC9knN9w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hRBz1zBS6+/ctfSNgwu0zODW6eOBryXsbXP62Deo6eoWMGR0rNdiF3uIJfKb3KfJU
	 ytVybimzmHJFLPXJG60BNBLwo6ne6keXYmpGjH8p4H5Ve8sv21oSQsa+tjWL5uuuRv
	 VSx9Et53aue3Qq+Yh1oanaXOBfe4AD/0vGF3qtARcM/HOVD+JbpmC7WaLFL5DhuPK7
	 yCaIeIEX9E4yVjgqVQ5L+ea191Slz6cyB70CEYa3KWq2AzmrXCKjXe5LeoKcJkXwQQ
	 tgPalZ0QrYeDev09fgasAFr0pWjrSFffr1Wk8bRaC2kqnWrbhwqLleFwDwsqWgdecP
	 +p2Pxho3MScyQ==
Date: Thu, 10 Dec 2026 10:25:00 +0000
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
Message-ID: <20261210102500.GA49569@kernel.org>
References: <20260601083642.908433-1-lee@kernel.org>
 <20260601083642.908433-3-lee@kernel.org>
 <877bhhy1tg.fsf@dell.be.48ers.dk>
 <20261210091803.GX12361@kernel.org>
 <87tsklwiek.fsf@dell.be.48ers.dk>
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
In-Reply-To: <87tsklwiek.fsf@dell.be.48ers.dk>

> >>>>> "Lee" == Lee Jones <lee@kernel.org> writes:
> 
> Hi,
> 
>  >> What happened to this? I do not see it in linux-6.12.y yet, and without
>  >> this USB HID devices sending reports shorter than their report
>  >> descriptors are broken since commit 0a3fe972a7 ("HID: core: Mitigate
>  >> potential OOB by removing bogus memset()") was backported (in v6.12.114).
>  >> 
>  >> Same for linux-6.6.y since v6.6.160.
> 
>  > How are you looking?  I see it everywhere.
> 
> Yes, sorry about the noise - I got confused by the fact that this got
> backported before the commit it references in its Fixes tag.
> 
> I started looking because I have a HID (-abusing) device that sometimes
> sends short reports, and those are now dropped with:
> 
> hid-generic 0003:0600:01CA.002D: Event data for report 125 was too short (1023 vs 31)
> 
> On Debian 13 (v6.12.121) but NOT on Ubuntu 7.0.0-43 (which is 7.0.14
> based).
> 
> Any ideas?

I pointed my little friend at it - does this help?

"
The warning message from line 22 comes from the check added in
hid_report_raw_event():

    if (rsize != size)

which logs:

    hid_warn(hid, "Event data for report %u was too short (%u vs %u)\n", report->id, rsize, size);

Previously, hid_report_raw_event() padded short reports ('size < rsize')
with zeroes via memset() up to 'rsize' (or up to 'HID_MAX_BUFFER_SIZE'),
allowing devices that send variable-length or truncated reports smaller
than the size declared in the report descriptor ('rsize = 1023', actual
'size = 31') to still be processed (or passed to hidraw / drivers).

When commit 0a3fe972a7 ("HID: core: Mitigate potential OOB by removing
bogus memset()") removed the zero-padding and rejected reports where
'size < rsize', and the subsequent USB HID fix ensured the caller's
buffer was zero-allocated/sized to the descriptor maximum ('max_size')
rather than passing the raw USB transfer length or clamping incorrectly,
the difference between the two kernels comes down to one of two things:

1. In the newer tree (7.0.14-based), the transport driver (e.g.
'usbhid') or hid_input_report() is either zero-padding the buffer in the
transport layer and passing the padded size, or a follow-up fix relaxed
the check for 'hidraw'-only / unparsed reports (when '!(hid->claimed &
HID_CLAIMED_INPUT)'), since 'hidraw' only copies 'size' bytes anyway and
doesn't parse fields out of 'data' up to 'rsize'. 2. Alternatively, check
whether the follow-up commit fixing USB HID buffer zeroing (which zeroes
the 'usbhid' input buffer of size 'max_size') vs.  hid_report_raw_event()
checking 'size < rsize' differs between 6.12.121 and 7.0.14.
Specifically, if a device only uses 'hidraw' (typical for vendor
HID-abusing devices with 1024-byte reports like report ID 125 + 1023
bytes), rejecting 'size < rsize' before reaching hidraw_report_event()
breaks 'hidraw' consumers that expect short transfers, OR the transport
buffer was zero-padded in hid_report_raw_event() using the allocated
buffer capacity rather than rejecting short reports.
"

-- 
Lee Jones
