Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033876;
	b=JCj6GdZHIEmEh1tp7EGn4cEvlW7OSrs4EDn0FhrpJD8y93PC4TdxELQgD32ZmoWwlnaB
	 ik8Y25tCnSwEveLtJan8MRCaOb+zQLw0kqX4RGTZAVDNP3bYbF0pNSlukEVdiHAv23NvT
	 +c85oZkeW6b6DIfGANMjiR9lE29demFhROIobet7u45+NmbYK80hcnQEshVA7HMEoANIS
	 XIRIE1KhE3rjRR+uNeX9y+S0pYwiSfN3MIZNWbzlVU3xyC8LRBmrQ2JW1H5/r44WBuN4q
	 /FklhlulNfkZjyU+PmTS3R+9gGYSNsjWh8nBqmx+Di5lcw9ogvLzcc2q4O4cjNZCFbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033876;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B7LwKrI/apothEnv/ygFz0/Tv4pIIOQifqWK8E1N5K8=;
	b=yBe61GsYPyjSpUX5azcMtGbMjhxM09NoluhHTqkQvhV8UWZmy7n5XloDS2Aq6Il+dCck
	 srTWPgIC3E/sBxGiNGlFVgX6eqOuPto14uYTemlMzwsIl0VqfVSeq7SBGBrJhSRbsCEBP
	 3Us/KXHyLPJ5K7yEl2xNbKF3w07SZwpwufILgmP0RJL+xTCEohWkqZ3UOgrKrwu587rYX
	 GXDqKiz8TnJYTqNhiVScbnW4QASs/f+V+prWdCWwos7HFwbzpWVUw1L6YbMQcF+Lm9hD3
	 8Fc+6ANwjucNr/ZE+qBYEBlyjTmxjF1v8iOnQFqlGAsXxFDb4795aQEC+B0PHkfSgzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPlXWm0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26DE606A33F;
	Mon, 30 Nov 2026 10:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPlXWm0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FBC11F00898;
	Mon, 30 Nov 2026 10:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033876;
	bh=B7LwKrI/apothEnv/ygFz0/Tv4pIIOQifqWK8E1N5K8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mPlXWm0FUS6bMPD6mysriMbUwP+ElZdnwuAgY6HUN5munvr5+lQXbCzWa1ki5kayv
	 wXFnDmiziWMZ+BTuvHSFgOrJyuF4oP2D7n6KyvcK8GezW6HPMc6LsjajknUhFE5ZBI
	 NZvJ3+TELyi7+NUC4sa0eOImPCCwdsW/IHpRLkqJu8rE7lOETGBhLMKKpp9QeudUdy
	 eHHofWol1qARXVHZquMd8H/QKRbImbCQ61d9OiwiJt+fmVaqmMFKJj0fMBXgSCRUOX
	 S+MuPwoVsDVrr5E9kFgcj+5T2nLl/aiFc3Wbb7mUPwCYMO678mg7r/f/0BkEHe0UWZ
	 u+7ggFDsEOD4A==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xXySH-00000003Plm-2HyC;
	Mon, 30 Nov 2026 11:17:53 +0100
Date: Mon, 30 Nov 2026 11:17:53 +0100
From: Johan Hovold <johan@kernel.org>
To: Manuel Naranjo <naranjo.manuel@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Message-ID: <aw1NUZlvl3cQdsfJ@hovoldconsulting.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>

On Sun, Nov 29, 2026 at 11:03:51AM +0100, Manuel Naranjo wrote:
> As the original author of the aircable USB serial driver, I'd like to
> remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
> was last sold over 20 years ago and is no longer available or testable.

Why do you want to do this? And how do you know that no one still has
this device and uses it?

After the driver was rewritten to reuse the common implementation in
2010 there is not much driver specific code left so I don't see any
reason why we would drop it now.

Johan
