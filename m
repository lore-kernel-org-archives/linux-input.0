Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116181;
	b=bBErZJMgg/jKL/yBMBCjzFNC9pWlsKFfWVp+KRQL7ptqaygIAVZ8NY/Y3Nh9nP/Qe4af
	 Hi4BuU7GxppgmY7/uEVi3v/wG8DHUz+iyje/mDjiudIsZZe2cxnvrM6HI9tR8p2TyB089
	 mp289gj3jDrou/PVlEOQo1wWIVtFcnE5+xc5F+44e72hzsRr+aZvkOyFzWRZ4YAnSf9ol
	 MYKQFJcR9OncMocHzoPb7yprBJBixHn+8S4WKmp42zU61Egh7qhBBVXvhN7pfEglvHNNG
	 1G28Ke+wfuqtScjbfAXRYwgb7fgK86OMHNyXsAC3cT5nfMDWNpSslRjvyFFqDI7nsng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116181;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=++WCVuJnXNYhhDqbxZZZ/keKheQ2acOS0oQziX9Jrkw=;
	b=Da2VXwWnHPInAi7R/0Mae8jhnIiQopU2uNSPA5UNeChi4P4m5RgrG7+udMPsgRS2bb8d
	 WvMAOsdMFLN4t6KhkhUkqukFMBwvEUDg4EDvpIMPXMPPvXKS56W/5Eh3+fFN37EKLfM1J
	 ucq/9JsLRUyvCPuBe10r//2rA3uogARBLnD3VhtsASmfopV5YJ5z38f9KUAx39loRbzmr
	 JB7lnvk7yKvC7CgRnWXzR6p43IG9FcA1+FXCeykHjMCtJl08y7xkT6od5paA/7a5+rP2u
	 +X68sjl48eqGgd0ChfPl7+VM1CLN9rFsL4BkjO2bpbFo3Kgb9VyV6KuztV2gZw3KWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f72j8zx1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0F8606A325;
	Tue,  1 Dec 2026 09:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f72j8zx1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3AA61F00898;
	Tue,  1 Dec 2026 09:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116180;
	bh=++WCVuJnXNYhhDqbxZZZ/keKheQ2acOS0oQziX9Jrkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f72j8zx1MyxeTZAxgtOqYdcdvmcKkTLltNqspTlGFylmNLW8sLozXeE9DdLj/FoH6
	 gnyfLjno5O3OrY2UKrbmUBkqe41wCUhVamSNxGTo02eN5dYzn8hWFLOF5dVKPJ78OM
	 3QCWJRUXqvTi1X+LaHeOIhbEcHVS4f3hm70JOhBFok6W7aFVmVCe/MxMB/khAj31xA
	 RSQbEXdKtY48/1gYVtH/0+eKXinmKHmWo6cuU43YG7VJkbzV0coEJElVWDqwMu73w5
	 3O6yQfjl12qEkzROOcLnabBuQBkK6cUd3GPNSdiL0HiPjF9NAAdd/iVAv3Jsh54jrO
	 42bJXCSvvP4eQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xYJrm-00000003ue5-1MD1;
	Tue, 01 Dec 2026 10:09:38 +0100
Date: Tue, 1 Dec 2026 10:09:38 +0100
From: Johan Hovold <johan@kernel.org>
To: Manuel <naranjo.manuel@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Message-ID: <aw6O0uxqk6jC4TK4@hovoldconsulting.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
 <aw1NUZlvl3cQdsfJ@hovoldconsulting.com>
 <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>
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
In-Reply-To: <CAE+Q+yncTc-9wppuu-vzYUWKFFx+SB9syEbB6hkm9uXyt-hy2A@mail.gmail.com>

On Mon, Nov 30, 2026 at 11:44:21AM +0100, Manuel wrote:

> Because I was part of the company back then and it wasn't a sales success,
> it was used pretty much by us and a few other people who were not really
> Linux people.
> 
> I'm fine with it staying in the kernel as long as it doesn't create any
> maintenance work for you.

Ok, thanks for the details. I think we can keep it for now, but it's
good to know this in case anything changes.

Johan
