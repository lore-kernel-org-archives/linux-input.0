Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040922;
	b=IBD8q2/jpoFAw9aRMYpzt2RZuccJLkkL+0h2AuiFPqYyHZljF0FxsUD3MheBbcbcOloP
	 CAcyYcFLw/hjzTn/AXeia81Bgqyve5h27R2PZMBUV8q0cIoZ40dQnFVHzZdBsinzVb8TT
	 mFhGhSt1hhLUuunKNrJ5YGKQ7j2uy2ZKAKCmPKr5rmSB6W+8owmdUQvcysSZ3426grzee
	 PnznH67ro9DPd24y+XzNNSNAQcRLfAp4HnZddVBhVEOTesX3/E5Qf243FfTIcTE4BbrWK
	 7SKKSCmxYXxpWPVB3x9kN/UcoKm0uJwkMiAFzvL1OHdILldPxo95mAUFNdsH/FkmRFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040922;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FTzZiWnlooFXHbWHhuYdAubiAL2GNO9XunOgoXz1YnI=;
	b=gGnnwPbByUniLO21fQ0UC2ck9KV6A/128q7QUAz8nszHyEaYxJXmY9vuoDpSMzdio1q/
	 Wy9pKWabBcnEnpmBwo7RfiFRAG+Ob+6rc0ojaIq9OIJErkwTY7MdMJOawnHdTB0TQllTP
	 NR6nhcPh9wpQqs/lghEObBvBpISNLjhw+ToEn+VkYx4XuBIdH08k3rj2hhDo+ufbNdV6u
	 OhNQirS/n3nwRsBTPn7Z72P+xKZVjsV0B6JsLGLS2IGJMZnJvl2vc5SE6B3zHhQQN8d9f
	 Ayz9P5iuVakZvwOGf4MHnsOBkCDBLS2anEgFtO9Uwj0Bba6vyc9z7QHQGXcmH0nVFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX0jVMKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BC8606A31A;
	Sat, 12 Dec 2026 02:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX0jVMKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF9361F01562;
	Sat, 12 Dec 2026 02:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040922;
	bh=FTzZiWnlooFXHbWHhuYdAubiAL2GNO9XunOgoXz1YnI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FX0jVMKsSztQXpO/SuKy9vibvF5nX2FNZwerDkOa5xGL4/rcb7yN6rqPKB+S4Nu2y
	 UxS1dNkwGr9POwA0wsIIwfApT9p7ZpLkJUbPSxcUSDFJcqZb9MRxxDnh1blaRwpdrT
	 zb8srDR9JxAvei/ADcoKRJSeclXQneUaEnqpPQLBwQdwYj6uWoJdw7E62bX9ajhwYT
	 tsxDrrZRh82s9dB9xLe9nE4T7phcHYajemufefIu39QaZV1C441ZutcdhcDO9pbQZJ
	 hn1TcqIa7f+fjdA/WmLK5nZOoqLPbBPBgASBW+9869G9+1EbWM7x856V1MjCbHv551
	 MGAfMMuAXFTsQ==
Date: Sat, 12 Dec 2026 02:01:52 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, "Uwe =?UTF-8?B?S2xlaW5lLUvDtm5pZw==?= (The Capable
 Hub)" <u.kleine-koenig@baylibre.com>, Adrian Fluturel
 <fluturel.adrian@gmail.com>, Andy Shevchenko <andy@kernel.org>, Anshul
 Dalal <anshulusr@gmail.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>,
 Archana Patni <archana.patni@intel.com>, Carlos Song <carlos.song@nxp.com>,
 Cosmin Tanislav <cosmin.tanislav@analog.com>, David Lechner
 <dlechner@baylibre.com>, Frank Li <Frank.Li@nxp.com>, Jiri Kosina
 <jikos@kernel.org>, Jyoti Bhayana <jbhayana@google.com>, Kent Gustavsson
 <kent@minoris.se>, Linus Walleij <linusw@kernel.org>,
 linux-iio@vger.kernel.org, linux-input@vger.kernel.org, linux@analog.com,
 Marcelo Schmitt <marcelo.schmitt@analog.com>, Marcus Folkesson
 <marcus.folkesson@gmail.com>, Michael Hennerich
 <Michael.Hennerich@analog.com>, Nikhil Gautam <nikhilgtr@gmail.com>, Sanjay
 Chitroda <sanjayembeddedse@gmail.com>, Srinivas Pandruvada
 <srinivas.pandruvada@linux.intel.com>, Yasin Lee <yasin.lee.x@gmail.com>
Subject: Re: [PATCH 00/12] iio: Fix firmware, DMA, and HID sensor bounds
 issues (batch 2)
Message-ID: <20261212020152.301ef4a9@jic23-hlaptop>
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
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

On Fri, 11 Dec 2026 15:29:14 +0000
Lee Jones <lee@kernel.org> wrote:

> These issues were reported by Sashiko.
> 
> This second IIO batch fixes twelve firmware-parsing, DMA-buffer,
> HID sensor bounds, and driver lifecycle bugs across IIO drivers.
> 
I've left 3,9,10 as waiting for reviews for now as in drivers
that tend to get reviews.

In general I'm being fairly aggressive at clearing out small
fixes when well presented (which yours always are) mostly because
otherwise the pile gets too high to keep track of!

Jonathan

