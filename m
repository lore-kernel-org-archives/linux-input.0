Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.67.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696779;
	b=rExn8zh/f8OcAxW1JzQWqC8JICu47ngY5DTaoq7IOFdKkP746N8De/ZuGz6yzDF6wPpr
	 uq4HPf02w85Uq+ezQKoNcoXoe/SKlUAte1Xj3mIT1YypJcuJKj9sXwTqKhgD+L6OQQmts
	 hJ7d2mUh44quFPGm9HDvRDFjitNPluioq+mQMnKrlSyK6wUtPoCx6B03YORjhXCueDqTG
	 PtTOM+3FSOJiNZjc8ASFPT5ItodZEgIbNalapXM4nFzM2GxkgYzemay/BtdriZ2cmYz0C
	 rK7nAJKSlK3VkATqgll2RgdSwF1lQ3Omlj64AUizwLJ8fDuENa47wp/J0BHSWdI07tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696779;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-JNJ:X-Apple-Category-Label;
	bh=abfaY09ZS177ta2oD4SQof7VeLTKyPqKCuhJWKoKljc=;
	b=iSPDQfNynnHmmggJtRKpB6/nGxng/3AduaQuMQscpYFQ09wGMsxlde4lcIKytXgZm38l
	 PtVgUd2h7crjhwyi+v0tRNOt1jOutkUEfv3qAqtJauEPsI6oAvStu0W3OUnQULFciFW7K
	 7Bn5SbMdTs6Blkv751C2aih7o4c4+s1QhqdddGiMT2IEH/iSB3TZ2YO4mvqyEi2FekBws
	 7lCj2wa6EkvA6peWBy9Xedj5lOeVem3huAO2cBntuS4NMfci67O16Ffu5UsKyLmIi1q2E
	 oTf+tYs0I1sG+BH9fisE79KRpmfpMwTxK+Q1R5oQc0QYaQvoSq1fpX2KpjQnC4FVP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=0GXn1IqI;
	arc=none smtp.remote-ip=57.103.67.117
Received: from outbound.pv.icloud.com (pv-2006h-snip4-4.eps.apple.com [57.103.67.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D08606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 16:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=0GXn1IqI
Received: from outbound.pv.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-11 (Postfix) with ESMTPS id A3AA4180134B;
	Sat, 19 Dec 2026 16:12:54 +0000 (UTC)
X-ICL-RepId: 01a28f13-e184-796c-b6f6-818de26c79c6
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797696778; x=1829232778; bh=abfaY09ZS177ta2oD4SQof7VeLTKyPqKCuhJWKoKljc=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=0GXn1IqI8Cin4eNIPakc4dmR3S5qByj/2pjXP62Cnt7NcWYAK/1kOjbMVGxRn9UbN6g3NICjZooQXFF92NDa5tDRfk/V4qe1OamaAjwxcABkgk9hGLwsNbvuNEYLJRKoaLYhAHIcbqsuOZll5aEwkQtVZ52GngwQPx/OLIJKUX/DmPby/R0FWP/HOC10AJt6/a3kDHjvYDKBKt24oTTOgrCT9iHV8a0fsl2k+ypoR6RsFK5EQ4FJTQ9l5WVJWYNG7zOf+wMc8ahtMjs7S2YX02qd6RYbV++v5tpITmFcoA9G9JtJK17k3MKZ95PdOZJH2pB1vNOyTjFKDuyA0SlBfg==
Received: from komputa (unknown [17.156.192.29])
	by p00-icloudmta-asmtp-us-west-1a-60-percent-11 (Postfix) with ESMTPSA id E25B61802AFA;
	Sat, 19 Dec 2026 16:12:52 +0000 (UTC)
From: Cristian Mazzotta <cmmazzo@icloud.com>
To: i@rong.moe
Cc: bentiss@kernel.org,
	dmitry.torokhov@gmail.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	cmmazzo@icloud.com
Subject: Re: [PATCH v8 07/15] HID: haptic: Convert to a loadable plugin module
Date: Sat, 19 Dec 2026 10:12:51 -0600
Message-ID: <20261219161251.48604-1-cmmazzo@icloud.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <67d8f436a393757c594ffebd82f9cfbc33ebbb60.camel@rong.moe>
References: <67d8f436a393757c594ffebd82f9cfbc33ebbb60.camel@rong.moe>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA2NCBTYWx0ZWRfXwocYE2+OGjmb
 jyazWk3fBsYOc9jsamHOpzrGgQkFssNIs1TAx/exgaVb+T7IHznYND8YuyczpuogLCBsJ3jnyP9
 VZwslV9/W3e725tMbSzjkOg1vvyIGXkBHc6KylrY6Ek4rpbvK4Kx46Y6xesMJgHrEbsEvZwmk3V
 UpNRodjiDO4E/0vkpnHJVpS85m+5NmCX0U7h3q1bHRh6Xv+ei8R2CKEhCt1S5DudrdMW39sXncm
 Ugtmo4EE8LM11cvqi3gH83TFN/lZrjPPy9lNpCkCNX6U0LsnMgrTCTF64x/9DsFGGDp3vjQMRsx
 1iPyjpQzzgZXU+8sKlrNKrb17vP/YboMQ1TqFsWvzKdEbSNagiR1zgbLZgHdNc=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA2NCBTYWx0ZWRfX1KFsnKhVbMu8
 QP0QqDz/wRjtNKdE7/SEF01JHIWbRk7hhhOC1xEbXZY+n04SHke/jgIp6ua9SlHH5rSKUF+BAkV
 81b1LLOk2zmMGd2U8jDmPg3JOr7yfnw=
X-Authority-Info-Out: v=2.4 cv=JKKuIMKb c=1 sm=1 tr=0 ts=6b26ad07
 cx=c_apl:c_pps:t_out a=aW9mcIavGNWWFvFFKOxBSA==:117
 a=aW9mcIavGNWWFvFFKOxBSA==:17 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10
 a=zMoZyIPnO1cA:10 a=VkNPw1HP01LnGYTKEx00:22 a=FseGFa0Ubrda8wqeEFuV:22
 a=P7etdGM06G5P9IIgWVMO:22 a=VwQbUJbxAAAA:8 a=oCJs8q-oAAAA:8 a=pGLkceISAAAA:8
 a=ng-wyXdEHnd3IcSNt0YA:9 a=qUF70SbvcHBaGhGVny9j:22
X-Proofpoint-GUID: 3h-XfNC0wsNNoYvhtYgc3A4bW5oDgW5Q
X-Proofpoint-ORIG-GUID: 3h-XfNC0wsNNoYvhtYgc3A4bW5oDgW5Q
X-JNJ: AAAAAAAB/KIujjnMgxmeuckVJ2oZV4RxDGvjKsZu6i3+RPKne/pQ13Qx/9qH4Tz1OSw/gA
 sZ9sdNCow3ZIz1rTvdZGxJrUn45ucIbU6WOOO61cEQ1EeyIF5sonTghCcur9IIHUD9tCtK
 p5ljZCdBeUe3u6DUBYExpHbl/Ycm8LKQMSnvkLCGmXtEUZVeqRFqRkkwjvea3T2P8UOfJO
 fiMnak7dKf54nu+fUaPJTxGYdiCAE1EEFaMyk25xK8A9AwK/QQsu8W3PAd+bHfqioPlrpY
 SSCgCeZg0VdWzOQT/oHarjdphY73hC/VMdJewyU3pNL1sEqTQw9Wz80zgjUbCfF5WDTVEb
 HXlZbMH0u7tnJp4dCfOxt4g5vCXoxw9VgyeT1UWVTqJD0SadqXGSnZViNlM6smHsmZlS8W
 /UYDEjXYNxoFOX7ZNNkfhXAgzf8x0WewBn/Vmw4vyGr9arOk9+IPkWfJ0liROmw4hTtr2S
 0f1GZ+SWYVVnNk9uWxUvFfXCRymL0aPH2pJSJBAhKpJsYmeRIJv3Pm+y+T6Q/BH2gfBT4O
 WZwWhitr76GS4SuNBk8UuyN7c3Lv5N8Mih+oedgzenxaZJ5P5R/evxK0K8X33lh/d6EUoV
 0URk/EkeFnkIZkZ2ojTPj3o3OFaWVin683zZ96i0T9IzaE/Su3koVamHWtzT1NSUa6Ntzh
 8ANfcAd8cPzshW/TsAZD30XlE4jt86dEdZkAwBG2WkA1BA/dSs9lH/WC91wVwTpwlFO+On
 Vrhzvu1oZ3qAGsmTXCX+3YjZGkmgU7QXhdFyx/gytxqJ+RO90YDxgDPckvf08hLhxmngIC
 Kfibp0TFi1NO/tbj2dGUQw/6pEpGRtnVd+HIE+Skvil2vVaxOtCNaqIqVz7XM4OkHl0+1t
 TjDC518ovh0urzyAe/c8bzi8BJOZU3c7EA5dCRqyi07ry50o3IP8t8F2/sdxSfkF1sgqnJ
 5h//5Ks17gK2V4R0uUntVyktzgXA0g1SaPdZh2MApG7WStQuPW61K/5ooo1iAg/UqtUqpT
 OY1thLgnbxmlqS9ujg6b5YLstswcGZ+SzlitFi1G45iyVa/8LVLE0FFniCHWCXX8jvhr5j
 2xruB7vEXMZaxFYgXliAEHl1XwkH+3OGRwCNxe8j4Xu01G9QGhaRu4wxUlhVhFDGBM3ZgS
 vpUSJwEYfHD2z/J6zSNsm/HXXHqYxksiJGHU6znewH3vbrVM4+vtU2GxKyqbNcNbuFh850
 xl8GTQA6yBGSoNVjDZoOrfKRu7yL+Wu9Xv88LI3MX7SK5n3Y8dAJ
X-Apple-Category-Label: MTAwOTY2NDY3NDc6JGNhdGVnb3J5JF9QZXJzb25hbCw=

Hi all,

On Fri, 11 Dec 2026 03:24:23 +0800, Rong Zhang wrote:
> Personally I am OK with reintroducing
> https://lore.kernel.org/all/20211221191743.1893185-6-acz@semihalf.com/
>
> However, it seems more like a hack against hid_device_io_{start,stop}()
> as per
> https://lore.kernel.org/all/CAO-hwJLtqNTqiWVeER0ZvtpVw7g86OobZ-T90Uww9HBc-77TXg@mail.gmail.com/
>
> Folks, any thoughts?

One more data point for the raw path, from the hid-lamparray side.

On my Acer PT14-52T keyboard (05AF:767A), GET_REPORT through
hid_hw_request() fails outright. usbhid's hid_submit_ctrl() rounds the
IN wLength up to the endpoint's max packet size (23 -> 64), and the
firmware stalls anything that isn't the exact report length. Reproduced
from hidraw with usbmon (23 vs 64 bytes):

    request: GET_REPORT feature, report ID 0x81

    hidraw HIDIOCGFEATURE:
        23-byte buffer: ok    8151003c330400b88201000000000001000000e8800000
        64-byte buffer: FAIL  [Errno 32] Broken pipe

    usbmon (Ci:3:004:0):
        ffff8e7af3ba3900 650940887 S Ci:3:004:0 s a1 01 0381 0000 0017 23 <
        ffff8e7af3ba3900 650941534 C Ci:3:004:0 0 23 = 8151003c 330400b8 82010000 00000001 000000e8 800000
        ffff8e7af3ba3900 651141805 S Ci:3:004:0 s a1 01 0381 0000 0040 64 <
        ffff8e7af3ba3900 651142191 C Ci:3:004:0 -32 0

Reading it with hid_hw_raw_request() at hid_report_len() works, and
LampArray probes fine after that. I believe this is also why LampCount
read as 0 on Aaron's v5.

So besides the probe contract, a helper that does an exact-length raw
GET_REPORT would also fix devices like this one.

Thanks,
Cristian Mazzotta
