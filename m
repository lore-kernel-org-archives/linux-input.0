Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798350489;
	b=DbyFFS69tkEIWDCUM7gEDzWhPzDFNa1Wf+/hnWdoZv00sW2nUxsiKkkRTcwXCnlQz/Qz
	 J3mDHu5S3OsRKmKC8k9oVhs4vAJ81N4JANvGXQnu43rBpz9CAypDwUFW/a5q8R6/+91C/
	 +kYYSI4a294MQ8nDuZZJeDFAR5FDIRSnjNCg7VXOEpI9yMy7euwTYYP4cFbhx+vl0BuL4
	 MdWhka84Plr0aS638HAjmKT0rm0e2mp1pykQ4J0TNyJ2iJe1xEDqKrkTH1ThXlndc8o6F
	 /wmHWeqc4VCnCrwD/nk/NxFZxtlWgbMe9sRlJ+ALUmT/x8xmNvDUgPZVR7DctPLdk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798350489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ztorvs62PEM6n36uOQEwqRssuqTXBPB7ca0fb22Se+A=;
	b=eSQ7mM3BYi3Z7yW8PsDiC/4EM6O8YSolVPKVfVYhA7PmY3+VXcT2YAGl3rL4YMA0j80U
	 DIWpvbnKEDKrsONzus9ZjdfbG24AEG48OEGVby01lazBDw6TJfpAeo4cYwtjB7GjgDXux
	 OC/GLOXhhCoiF0Ot8Um/qZ1iPNELPTTb9OevcOJ23NBiF89DcLfBoGaSAzkA349k8sBk6
	 wdlpE3jdl8G4/aABxO16Gv/odRjx7bg077uDv6ywFvR+p/zeztKU3jkvo4LebN057Zgxh
	 yAFkbQRgdW8uyCVQ+P/WTa71RrsN6Ues5B9ssOYrccBFAJi8VZxu9kkACMy2obKWwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeCG1ZLw;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BA8606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 05:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BA8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeCG1ZLw
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38abd922fc3so6761328eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 21:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798350488; x=1798955288; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ztorvs62PEM6n36uOQEwqRssuqTXBPB7ca0fb22Se+A=;
        b=OeCG1ZLwX3ApQlbmQ0qLOVFsJFWCYg51yNZ5HAvPQ3+cU5w13EyL2QYB6JSqOsQimA
         G2ohhlmXmmsdC/4H6n2mnMc48eappO1oTPi7CGy9MA2D5PTcm3PcGKWT5RSEAkTh/CBN
         F+1jo15wBaWAa99rEJuw/2cc/xwndvfY+HdFJSEVhk70SmqerOqZsZwJY2k7jduEFUUK
         drZKP8Obj0xPaeuGTgigROcVo9Ms6qX+9PmDeXQ99WpOUqXW8TU4CTd4gic1otoWn09h
         fYwYpbnEMKrH9dJI+D04HHynaOtSJ710RtTrIUhhN+U6WU1FAPhxsmBSH1zlZR9eJpyX
         Mzzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798350488; x=1798955288;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ztorvs62PEM6n36uOQEwqRssuqTXBPB7ca0fb22Se+A=;
        b=XsWo3CdPLtcbYtLmDEvgINDhAi3WVF7nVQnbOMegOAFAVxeC8ARksR0xSP9HpDnqTF
         2LQE4utCL8bo3xuwmUa0NF+Sxx8muTDkD6b98LCin9Jk5zf88wSSO+OT3nduwtgGApH7
         MkLZ/dvoOKFIBh02van4krpCsBOWQXwBuR6aHEGvAlvwqYjYe3TxNvl/drgFITVtYstj
         g5zXbySm4EoKGlPR37Nw1NX6kpoQZEEYMk1buoY8Q1YXByzO1XJtZCf3i76TfxwQy9dN
         f7Gt4Y6HOwDVbHWtQfcKpMJDpsoVqUSxJk/lyRZ3ITz0Yfgkr5b2jbhq9ZjzgQTMHG+H
         eYfQ==
X-Gm-Message-State: AB4q+uEgx96GOZUnZgPF1nc5ZKs/shFV1ZD19L1ABOdGdp7aaMqXCKwi
	y4aQuLHx91HpCv63/fzbggqViFwAhE4Uu1ZYNy0rbZPtkpjAG88aALtlmBFJLA==
X-Gm-Gg: AZFdTZfUzB58ZWC5LA8ezL8ejelO9qlAkrva6SxrQPp+UO99f1n3OLCl1YCsx+XwXSW
	5VKwYxnYhSjByrz5z2NRFZDqmrcspTPmcImadUOUTqIC58baDjTjOHXkCmmjmGLuoLjxkLnYfNj
	p3hFcNYSkhraNdI9YOp96C+Q7+5Oie7aYGhZ0CyWTegd3tap+i7Ge+Jg8veAfAE7obqMR40TRNX
	SuCco37NiTW6A0huHfEoKjOu5sPCcwMB8JRFRoBVQnbdATO6MP4sBkrGIlpp9d1ZUYmzOweyA9g
	+b12x/6h3Ubl1lAhs0Q/dQb3TCqU9xRmmC62wGNXR2uOEqebZzH+bXIaWG8EQ7F12RWeGGRISvj
	5d0DDLYA2fXendlx+sYsgE4cerB6C2ElvlJ5wD2k75VRPIHdqTZclnYXREaTgI2yROqGmQSJWiQ
	NO0QzGgZcSUmwGjf83f3rm+8Ny3uAWj5RZsgPTDgx2ARyyq8shP95E7mkcE3pl7jE63XxCdkLyO
	Msk/6/dF1Z9qQlBwHL4up1eRaHBPakalPzYPq77CoQqTySsNLoR+EtFQmhcIARHbdgqIoGtFeDi
	spS1roqA1ho2SuM15tU6LDd1TFf0PddkBOjiY+qgLRdA6BKTfgWQhaGs4MasJ4kYfqLImjNXbgT
	6SHwRCBUSQbohfrMcwcdysQ84h5HPa0KXonUNHQ==
X-Received: by 2002:a05:7022:787:b0:1c9:38be:3d46 with SMTP id a92af1059eb24-1c9b6b6c442mr24415340c88.13.1798350488189;
        Sat, 26 Dec 2026 21:48:08 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm61771435c88.2.2026.12.26.21.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:48:07 -0800 (PST)
Date: Sat, 26 Dec 2026 21:48:04 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: xpad - remove unused xpad_init_output intf
 parameter
Message-ID: <azCmiYqRA3MiJSDp@google.com>
References: <20261021112612.31851-1-tklauser@distanz.ch>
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
In-Reply-To: <20261021112612.31851-1-tklauser@distanz.ch>

On Wed, Oct 21, 2026 at 01:26:12PM +0200, Tobias Klauser wrote:
> The intf parameter to xpad_init_output is unused since commit
> c01b5e7464f0 ("Input: xpad - don't depend on endpoint order"). Remove
> it.
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>

Applied, thank you.

-- 
Dmitry
