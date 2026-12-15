Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378863;
	b=fvW7y9HikhfO45597jYOGob6eyh5iXnyf9m748g6onqMrP7H4mDUSq8Ms0K7RCEC+dG2
	 BBwm0hcK7ASxYF4NK5mlp0oSXq6gAm+5DHzuCKB9fhRg3KZlDjETq2MjqQ14728oMMJJI
	 BnrwzZw+g0XLtMIXRYxWnjsMqqWVOHfaP7W3r4bhztbDk7xMI2CK9iHUHtpiG6kEjWpUs
	 R0U5IspjUtevVm6UVGrdFlTWeNaRhhXLzSe6BmfqL1Q2ECRIcYE8fjYt+QRYgnyDAjDWS
	 5STqthp7DlylaIGo4HVfdSsRj1x3GI9e85/SILUOpZK/oKm5PSw9rYV5Ono3otv7Zlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378863;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Info:X-JNJ:
	 X-Apple-Category-Label;
	bh=D3p7PaPiir2W/rHKPXGmSgtAUyv8L8kKilKDcExSDRA=;
	b=Q7+Q1qrQWeBc/rW+covBb42uvbZI7Ao0ccycOPKQuszPlPlWy3CC5tSe8yfGO+Ed7X6I
	 /MlL0zDMUpOzNb3LV4iI+04Ry7PkSmgeSQNvOw4QXL4D9eIIc1YvqM3SF6Osnnu/H6Uv3
	 hjSIDGjOAi1YIFfXWne8zioJ+I+QFPalYDn9Ja4IykPytnIgynkEHXxp+2B/e72894vTG
	 uaoF1NIwNmy1rr37hMm88W8huVSH291EHhXFIpgBs74DGd+AOqEvq+wrPRTkLs+2s4270
	 IxCaiT+vKnHsjp9FoJkuqMV7QntfAb6YOXciRSWuM50w9q1y9MHzDaobMOeJfUD/FVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=fYhbyHBY;
	arc=none smtp.remote-ip=57.103.78.203
Received: from outbound.st.icloud.com (st-2004f-snip4-2.eps.apple.com [57.103.78.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F916606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F916606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=fYhbyHBY
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-6 (Postfix) with ESMTPS id 11AA418005EB;
	Tue, 15 Dec 2026 23:54:19 +0000 (UTC)
X-ICL-RepId: 01a27c20-e3db-7830-8caa-ccc6f29ee24e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797378862; x=1828914862; bh=D3p7PaPiir2W/rHKPXGmSgtAUyv8L8kKilKDcExSDRA=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=fYhbyHBYW1WXo2dzPzTJqAhOoGpcq5OLAP81u6O/ADnJIZFMS57LSSy2rbp0abl1fHMKHzJIsSeDdtLSyyfz48WSuHFMRGAhCzWW4ZgTI5qLPw97iCPEo1ZskHnGg3cleB3v3riobvjSZCJjBozMyZfI2hJcrYe5RkyRrQdKHGO85cY9YyZMj8mnumTwaENQOpvM55nXWeGPK+Mz0GWOAhKSTmcJBKC4sMZbvT83+ZQxtZQlAgxqgJrM/94Otip0+Bx6xhc/pT4Nw09KN5ZSfOa6Ppx9nJCA8RQKG2mnaix0jjSkE4MthaVNpgUGs4RLAMPsmfSH/VSTwtSlzT/NYA==
Received: from komputa (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-60-percent-6 (Postfix) with ESMTPSA id CFFB118005FC;
	Tue, 15 Dec 2026 23:54:18 +0000 (UTC)
From: Cristian Mazzotta <cmmazzo@icloud.com>
To: i@rong.moe
Cc: aczubak@google.com,
	aer@tuxedocomputers.com,
	bentiss@kernel.org,
	ciro.pedrini@gmail.com,
	cmmazzo@icloud.com,
	dmitry.torokhov@gmail.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rydberg@bitmath.org
Subject: Re: On the hid-lamparray design
Date: Tue, 15 Dec 2026 17:54:17 -0600
Message-ID: <20261215235417.10116-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <e2b475b209db1673d51da3b86b249443ff6a7684.camel@rong.moe>
References: <e2b475b209db1673d51da3b86b249443ff6a7684.camel@rong.moe>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Kw564JUatTkjMgwdkIQElkWp4u9Pr17n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5NSBTYWx0ZWRfXxiz5YrWbL3VB
 MdYs4CLnIQNBGd2FkTJjIecDWXcuzj2ikXr4xzs6DYZm/YsmysoOQPi9jExEWgpZfpUQT0nO1Se
 pxYtM6gf1aFzz+j2EPjNfkU9c1xABXOzqgAkkmvJr2F4q/T2l7LeZK3p7FSaNubrGy6Df08nPrI
 KouAKoVQobruRCk/3qDLj5HrT5Fv9MRdoSqVLQ3uzOxahd6jabdbOhqNKZnnJQJyUqJskfTAt/Y
 Fe5idRwbKI7Q6Lm7iugwN9hZoCxSQQn9k9ShkH7U3kau24nBpspQctRPSpLpz3QMnwS2LjVshzz
 DNJyg1f4DpApc8dQy8f130pOz46MiDpAlyjm22iyGXPOboU2/0uweT939wFOZo=
X-Proofpoint-ORIG-GUID: Kw564JUatTkjMgwdkIQElkWp4u9Pr17n
X-Authority-Info-Out: v=2.4 cv=S4lMU4sP c=1 sm=1 tr=0 ts=6b21d32d
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=M9Sav1zvfn_GK7Wt-FcF:22 a=bC-a23v3AAAA:8 a=daMFw9xkCSoqZpxIXPEA:9
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5NSBTYWx0ZWRfX445PZexBzQVN
 wPaWNOrpYLSe86UhlKR/7t6aou5fSalhlLECjRERlBTWn7/SL1ugKGV07R4etJb7n4IwyR8xJe1
 LJlSLAYJO11N2gtiA/aqpaR1wM0Rhj8=
X-JNJ: AAAAAAAB5Q9hKntiFoKsMWjPQ/D9Nujq5nqj4aRiDWvCfNXG4xlvafAvc6PIQHMhbTMHeL
 dOjGF3TmSfQJTgKvXrxtHOg+Nnm487amXivrjp7shW48Q5321HyhTHOrcx3BDLyCbrRox2
 5z0DZCWlW08x9h8nSnRhywtx/MHAeae2Xvs0RyUn81eLptbaRHva6BvJvZMqR1S0lTnqX1
 DKrzOOyPr/GySwuMwjOKXjwD5K2lD4vwTfN7jDvbuhryGIdubzHFB516Qtv1UACDqWDcr1
 rEe1NBic1OBC9mSn7Ym5if8En1xugi5PqAOO7/Cd+KDao3+09KDb5qSc+2QfVyYfgAlJOi
 jq/ZDzWSktDjpbn/3U6iM5jRrtiSIwz9w8r7HD9NPynmajkIMXF6zAGzRKIvKI/PMWpOFR
 /Askx+f4Gx1eVV/Mchd+JHAYb+/RJjjJEY60sa8yadqz6/Jx/itRDs+PAOMIOzq5u/4X4Y
 XO1tILUSJkV4hr3i0MbDhHVftoRmCGk/mp15eQ36kIZlNN+dvxWjvzgp7+l71kO3HY0nN4
 /NDQlmQwrTtcEP/AqKR+yi+ztuBglWsapEF1IsBParvGAcDYgx40VH3qeZYhpf/KpIZ7FS
 dwv6Ich+l1qSd3IeBm9mAQihYIC5J/gyLcMJhYJmpMFK5vDTh9ntcMZo0BsBBltgO4lkQ7
 5RL8yWSqe7Ir3LgpgJfm9lwqchcT5dOloGRyJF09DVDzo0TPpJ9Y1mZY4CEpKWepxiK7PA
 4VFxN3QriRyZTX+H83ZG4yB16R5v0CgcmWFcDQZh3GYkAKCf9Tth3SNEBBOxByJgJGJiWA
 hZYxTm+i2ZlnjPfh4528eP4dpR1h7eK+rYESXsvSxvHgfPdxh/Wqrxzdra55A4c2QLEnor
 08YEzT8JIqXPReHS5HO+7BMrPzSMUqou4EdaVUNrhkCj8gvrNkXJqZoJcZ7RlKuXafQ+Yl
 RY8di3x6vChvNZxjS6nFZiNb7dfKyOdI0iRkOcyVd17vlqLnTeZJQZNno88mM4G3q7ygyp
 u2cRjSuosC27Hu7u99xZYnzrx0fMEQ/4scY5/C9vWuuWYEw1lmTffFrCR1jRRWD0EVeNZv
 hpcnicJ4HwQHtkUrBN1nPvsxzq8glFu7RoZPKouVRnRGWBas+UabDdwj37JJ2Z+d++YvmU
 jlrG3Lg5fjpfHZFjmHP/UPMUlOZjzrg4agopEj5voLGhJbItUMtYmDev3Lu1BNvrpCZaUI
 jVEwmaxnlz6ph0HoFqR8a5xWkJX1M0F7XW6i7g+m1t+vvw0rkuTeXMKKe0SiW23JWmWJ7O
 HeafmnwFZkyQbgviIxDCcPTKddn5Gf0Rs6mDwI5XZ9T1PG0jmBGEEsOg==
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hi Rong,

On Wed, 16 Dec 2026 02:04:52 +0800, Rong Zhang wrote:
> Thanks a lot. If you are interested in working on this together I will
> happily add your Co-developed-by wherever your contributions are
> significant.

I'd be happy to!

> Actually I am thinking about introducing a generic helper for
> GET_REPORT() in my hid-plugin series, see
> https://msgid.link/67d8f436a393757c594ffebd82f9cfbc33ebbb60.camel@rong.moe

That would cover my keyboard too -- assuming it sends the exact report
length like mt_get_feature() does. It might also be a useful data point
for that discussion. Besides the probe contract issue, the
hid_hw_request() path actually fails on real hardware under usbhid
because of the wLength rounding. I hit the same LampCount=0 on Aaron's
v5 as well. I can post the usbmon trace on that thread if you think it
would help.

> I'd prefer to reduce MAX_LAMP_COUNT and initialize
> collected_lamps with `= {}'.

Sounds good, I'll redo it that way.

> - We need a wrapper between {hid_device,hid-plugin} and per-application
> hid-lamparray devices.

I'll start with the hid-core hook, since I need it before I can test
anything on the ENE controller. After that, I'd like to work on the
wrapper. Do you have a struct shape in mind? I was thinking the plugin
priv becoming a per-hdev container that holds a list of the existing
per-collection hid_lamparray structs, keyed by the application's index
in hdev->collection[], but I'd rather match whatever you're planning
before I write much of it.

Thanks,
Cristian
