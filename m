Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805084;
	b=38zHG736pKdIDcZ7HFLdfjVmRgI8gaWaZinoOfX2PkZo2+/8znVX14IDgLTKb67+g34H
	 //LmdALVAK42hV6F8GUhoxk9SePmWQDUopKl21ulTpKgdrosQSJXrX7USZmmyRHam0XpR
	 1t2g16KR8XYQdLD7/uSx/SAPVriThn8/pgvTjMzohSwsOcUuLQOMoFRmYLAmtt2asy6Ys
	 ut32zIMcC+PPNvMLtKyhszzMn5cZQoWr60sNcol7v1SndihHsyp/wRg/abSm5AS4PJpjq
	 O7XwK05TI2ughxe1uLUb9ywIg83PN4Fk4RhslZ+GsS2y3+gXqVaGeHkODpV3dlrhQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805084;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ia1FabNY57hX/ObymX/eWzLyUYs2WrQ+8Pu3K0o/jFs=;
	b=pJERdFax/rEphz+G+ye8ukHace6dD5Ac1jNh8VYyRWFgYK6m4p+KvDcK4xd91lLpKIdD
	 IG/kT05ZdVHtfySgIF7ATKenv0JmcnqpJegMe6sP9sSz8GX4jTH2W2jtxKKlravxCD+lE
	 6oNdyBQmCNgpmfUOpb6Gsc1FjGG4CWwfW8YxVXAl/Oxg4qLF6Dk+JSDh/4dKo1zP9im3R
	 Lex4jMlNR0piLxxoQwTNW/YRE0okyeWVbq2ndf5OBMiFRRivuF/MFauKA3TdWMn8Jh9AN
	 2AzDV5fzvD0wRO2wcopWFSQCgxMNziRuvqX2zr78N/jsYSORH4themzMGEsGjP9kTFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBdP8Iwc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80556606A31F;
	Fri,  1 Jan 2027 12:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBdP8Iwc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130451F000C4;
	Fri,  1 Jan 2027 12:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798805084;
	bh=Ia1FabNY57hX/ObymX/eWzLyUYs2WrQ+8Pu3K0o/jFs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VBdP8Iwc2bShrTcpo2iSm+CxkztQ9nZHPMLNMmbU1/p/53rjkJdxmdIGQtCfQAM29
	 wQc6AVXLS4CCGK5HoTjxM4B/6lh92UdEwFAQKcuaPbTSDzzXo+CoeFv/FSnjSx3DaQ
	 luzFMq6iWRFKKN6sSCDRP5vN09CyyeAonprub1YkKjzv7xHSYOuij2M0a4n6cv+PAG
	 Wk36NrgvuDj0LqUrEwoqTqAchgDqW1SEmwzJ7IVCjvrAVFdRDpau0OhhstN8Mz42gk
	 8LEX2GuW9lDDGsiQ93r0pBl77K/92VBgN6GvZW8zQrII2zgRYseZ0JiOVy+9Y2CGoy
	 YeD9GyvjGjUOw==
Date: Fri, 1 Jan 2027 12:04:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: ardox@axos-project.com
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and
 harden hid-sensor-prox
Message-ID: <20270101120436.166ccd94@jic23-hlaptop>
In-Reply-To: <MW9XQT.20S3C8NF0LGU1@axos-project.com>
References: <20261230133840.35156-1-ardox@axos-project.com>
	<20261231131900.381a36ca@jic23-hlaptop>
	<MW9XQT.20S3C8NF0LGU1@axos-project.com>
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

On Thu, 31 Dec 2026 19:26:46 +0100
ardox@axos-project.com wrote:

> On Thu, 31 Dec 2026 13:19:00 +0000, Jonathan Cameron <jic23@kernel.org> 
> wrote:
> > 
> > The discussion on v2 and how to handle some of the values needs to 
> > resolve
> > before this can move forward. For now I'll just take a very quick 
> > look at this
> > version.  Right now the scheme really doesn't present the data 
> > accurately at all!
> > 
> > Thanks,
> > 
> > Jonathan  
> 
> 
> Hi Jonathan,
> 
> Sorry for jumping ahead to v3 before closing out the v2 discussion.
> I'll hold off on sending v4 until we agree on the right ABI.
> 
> Summarizing where things stand based on your comments:
> 
> - Patch 1/4 (hid-sensor-hub): I'll split the refactor (no functional
>   change: `field` local, `ptr += sz`, inverted 
> `!callback->capture_sample`
>   check) into a precursor patch ahead of the Ordinal 1 / NullState fix,
>   use `for (int j = ...)`, drop the redundant `if (!pending->status)`
>   guard, and keep lines readable up to 100 columns.
> 
> - Patch 2/4 (Shinetech 3277:0059 enum fixup): No changes planned.
> 
> - Patch 3/4 (NullState sentinels): Agreed that clamping in the driver
>   loses information. Exposing a dedicated sysfs attribute (e.g.
>   `in_proximity*_nodataval` / `in_distance*_nodataval`. Happy to go
>   with whatever naming you prefer in IIO).

We'll probably only get other reviewers attention on the proposal once
there is code to look at.  Easy to change a name later, so go with
that for now and let's see what people think!

> 
> - Patch 4/4 (presence threshold): I'll drop the hardcoded 1200 mm
>   default and rework this to expose presence as an IIO event with
>   standard event threshold controls, while keeping the logic to
>   read/restore the threshold across power-saving and resume cycles.
> 
> Does that direction sound good before I start drafting v4 ?

Yes, sounds good.

Thanks

Jonathan

> 
> Thanks,
> Adrian
> 
> 
> 

