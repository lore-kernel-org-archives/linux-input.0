Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201793;
	b=Z8Mi1R4RIHpwjkZGqKObzqvosBhDd82t50jC0w47B7qmujocycSnV3IqD6RvSM4Q6A9A
	 hVK0igu1X97M4E4K5iFh9dChvjKZx4eMH6MH6t0xtWXxS4+ceK6z3eHSOCUJVdjlMdbY8
	 S2FfQiKWRif7XiwG0gRi9gEdTSQFSdm1Mg8cV6rDoidqPONsinwMS4hs2KUgnPSYQcnUK
	 6PilvxiT6HCCA0rXyel1meB5/2JFgTEbdt3tUi2xA80E2oIiId2Th+RADZLuQ+9sj/M3/
	 cLPi4Bxv6F6a3rAUWU2Bwe7U/sheywUF3F9PcJrY187CoJ51/e6LBOvg8/08PlEvaLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201793;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=R8R5clbzIDGij3iGRTSuMtJimjolG9+gTQx3pEhCGOg=;
	b=iV1nN0uZTC64411Fx9PwRK8WHaHcMHd9sbDbUiTUCS3D7MhQUDrDXe9z7RWRcTWQfnNt
	 D/ppyFBefWDrr8KN9VDf44LWZ2oHprzH1zAa3AKWIDITqKLM3XxoaQR4sSlbcREdUzOpR
	 VtwpbxrDPBb+GQNhNsZCVdE6faFjDTaXK9l7zEC8x71Mv7tdQeO6sweeB0FSV5y7ZJull
	 rN3/Tp1NCn5Qbr6+Gk7DeaDkWDGmA1Wm2vDqgh5+LkQRAVm1EVvLlhBaeiSsAA8TOwxRW
	 3zyCZrwvN4mpxST7f+AsscoArFOCkgfcZeebVkvyd9SuNtZRpFi8q950uBHIdZCQ4Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W9S45/Jl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 70395606A329;
	Wed,  2 Dec 2026 08:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9S45/Jl
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8C9471F0089B;
	Wed,  2 Dec 2026 08:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201792;
	bh=R8R5clbzIDGij3iGRTSuMtJimjolG9+gTQx3pEhCGOg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W9S45/Jl3ngdUk6Mqd9MaU/69fs00R6M+8t7oXNAe7TDX9VfZeIU3+MBjJUROUon/
	 TArQ5u6U6dI8JsHCtiQh0qgVOs0GJzbk2whYt0Yd75i/NTwvj5TWWoiQh2g4W+eXmI
	 490LhgQo0t05ASIEetXW60qXCdFxihR/Y3m5GgMDts4HKFeSOMrUdCyJLcLuNv/l1z
	 /4VNb30WS7AXD5TtxlHx2opgorguq12H+6h6EOQFi7PqZW1w6P4NJN0/1uxGrxesaL
	 +3SF2PEL9CncA5pBYXqvOTD+XEWJ4KyzEJ8iHsV9vXhh4TWFRv4D2/4NHlKW54ml8p
	 jQZ00WKkTBOBQ==
Date: Wed, 2 Dec 2026 09:56:29 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	sashiko-reviews@lists.linux.dev, Michael Zaidman <michael.zaidman@gmail.com>, 
	linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v4 03/16] HID: ft260: add GPIO support
Message-ID: <bkvvpn3gqd4lqdaimddovzti3ar4p7hpwrn7tk6y4gkcqr24t6@7dljjm6exjir>
References: <20261117200423.19561-1-michael.zaidman@gmail.com>
 <20261117200423.19561-4-michael.zaidman@gmail.com>
 <sashiko-outbox-219595@kernel.org>
 <CAD++jLkYkuCLgA27gQwzv4YW3Js5F4njJwDqCeG=5as1u_=KSQ@mail.gmail.com>
 <aad705560d3d562f7ad7703092433a88@gmail.com>
 <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jL=EWxORKsgdEmjYoXOosYxTieLOofUnNN=ssDTNm60JkA@mail.gmail.com>

On Tue, Dec 01, 2026 at 09:58:04PM +0100, Linus Walleij wrote:
> Hi Dmitry,
> 
> On Mon, Nov 30, 2026 at 5:35 AM Dmitry Torokhov
> <dmitry.torokhov@gmail.com> wrote:
> 
> > Yes, kernel/subsystem/gpio.md in review-prompts would be the place for
> > it. It already triggers on gpio_chip usage anywhere in the tree, whereas
> > a separate pinctrl guide would not load when a driver avoids pinctrl
> > altogether.
> 
> I don't know, it could be a mux between i2c and spi on the same
> pins and a GPIO driver wouldn't trigger it.
> 
> They could appear in MFD but I think Lee would immediately
> see it so that would be safe.
> 
> > That said, this rule is not really documented in the kernel tree either,
> > so neither humans nor LLMs have much to go on. If the diff below matches
> > what you have in mind, I am happy to send it as a proper patch.
> 
> This certainly makes the kernel a better place!
> Send it to Bartosz.
> Reviewed-by: Linus Walleij <linusw@kernel.org>
>

Indeed! Please send a patch.

Bart
