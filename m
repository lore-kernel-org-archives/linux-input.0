Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692038;
	b=VCaMMGhSHXgcwDEdyZSGGedxXTP2RvGizd5WnTfZl/h/v4/ifpGN35NYmsp6pfOPJDwt
	 suKJwsq0xUYVaczP1/hlFLMhx5fhukf0g8fpVmXLREYJu8JQN1MK2vs4zFO1A533F/kTn
	 TrVeYUAvEVg2acCVImYx+GAdl/jScS+/orkzm4af/Baib5AiexQXLN29vCm8h1uPpVepp
	 fXw97cIEjX7GncgbDtvb9h9+usQdxGMAKAjVAV31I4WZ+dhOZ82Jd7iZfc6qf28UcICom
	 pMQpdjQJYjerq3KUni3LMTvb8WEeURv3PK1mTGeFknAD3Kg94IE1pZzyTwS7yLNw3wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692038;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tnC/1TsrEHGk1EaFMfyVNQ79HB8o0AfAewZI/qqAjQU=;
	b=AhHpLmRLK0bKuV158Xwt65PZhGAkRu3APG+4fNcjQ+cWorXaLfMTKDeAUSG1TltdlBig
	 P+wKUUPuVCwVmwC3ihG4lI7l+PA9+1jijLQ/MxcdLl6C8bW2rj7D9PCJhQmBK4WPxvbOy
	 6RFBKNDPxFBPreIrcZsga5xal0rCtXMISJh+I35FuZ9H8i1kw7fesWdHIrS/MxurUkWp/
	 PQOqRGTuZBtEM/p6HntIipTmba2yJh3Z178G902vL//osnmtEsB7xkoHN6TcTfT36H/f1
	 sj53h82CulZPhaPhVjo+8cgw1v/icETlVAdR31W+5fzfZaAwioH1u8YHHtnDEVim/jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS4KalUP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB95606A31D;
	Tue,  8 Dec 2026 01:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JS4KalUP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3EEB1F00936;
	Tue,  8 Dec 2026 01:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692037;
	bh=tnC/1TsrEHGk1EaFMfyVNQ79HB8o0AfAewZI/qqAjQU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JS4KalUPAtemy+/z31pWtqGWNoofmuk4QxmVpM7hcRktVQYMokjfqtz3cjDyHCLXf
	 57QZB8WkYfzk3Ux6IiaXOL31bqR9oszWHVdWHJYI8TBV6SCBY32ycUnAyqLqQg1c3q
	 v37rjuu9wGyl2jXsUWoHGJ21NOnVHAClOFYz9usHUKOU9e3tJcXL0B5NUqSbvJU6YF
	 JDrc6e/Ph3zWoawPlbG3kACPXUCfDqS2763tuNTTSjPxzn3yJnlWfn7tXqpsvF2m9r
	 3wv8nIfmBWeDSibnC5JkcHP7DIXPXEH5OWUyDwfcE9InLFjhSveeMaE0CREsYFTjbw
	 Py26r7MAAgHVQ==
Date: Tue, 8 Dec 2026 01:07:13 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Joshua Crofts <crofts@kernel.org>
Cc: Sanjay Chitroda <sanjayembeddedse@gmail.com>, andy@kernel.org,
 linux-iio@vger.kernel.org, Jiri Kosina <jikos@kernel.org>, Srinivas
 Pandruvada <srinivas.pandruvada@linux.intel.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 linux-input@vger.kernel.org
Subject: Re: [PATCH v3] iio: magnetometer: hid-sensor-magn-3d: remove
 redundant probe errors
Message-ID: <20261208010713.7ccba338@jic23-hlaptop>
In-Reply-To: <ffca3069-3470-4b6c-a43c-882468ea0e64@kernel.org>
References: <20261207-19-oct-hid-iio-unified-print-framework-v3-1-ec0385912bce@gmail.com>
	<ffca3069-3470-4b6c-a43c-882468ea0e64@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 7 Dec 2026 11:47:35 +0100
Joshua Crofts <crofts@kernel.org> wrote:

> On 07-Dec-26 8:20, Sanjay Chitroda wrote:
> > The probe path emits error messages for failures where the returned
> > error code already identifies the cause, or where existing debug
> > messages from magn_3d_parse_report() provide sufficient context.
> > 
> > Remove the redundant error messages to reduce log noise and simplify
> > the error handling path.
> > 
> > Also replace the attr_count and *chan_count checks from <= 0 to == 0.
> > Both variables represent counts and cannot contain negative error
> > values, so checking for zero is sufficient to detect failure.
> > 
> > Signed-off-by: Sanjay Chitroda <sanjayembeddedse@gmail.com>
Applied.

Thanks,

Jonathan
