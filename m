Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90C3606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 21:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wdw+JYkn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kIWA7f9k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xagRe-0007pP-OI; Mon, 07 Dec 2026 16:40:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagRd-0007pH-Eg
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:40:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xagRb-0006Go-3s
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 16:40:25 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7L3Ve4581359
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 21:40:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RnNYMyCFzP0qMY7jfDGpi/k7klNAHA1tddf+Ze2YyIk=; b=Wdw+JYknD2eMPXCx
 tRujYhVWCuHWovrS15PA9ZBJqtQ145xXmlkXPDVgaJe689U8prVGya8ZoUZ09X19
 oPdc2UHyQcUKooc6V3Pu1z1Tkt/2aJMDUkt8e+/MX58AGxKnsOn5L1d5IxX5tKKX
 a3EOK94743/8bFKO355WwZJOn3lwmI/YXSjEajydZbZAKwxBe8YXKAGeySzg5I/2
 md8m22eH5mka5VcBGXvUoLy6PTo4VDaffJqpE/0KEx4dfoY8LZl7JO+Ojw5JEYAr
 5a7pm+TEH3lEYroT/egMNhkD0HkC45lpyKVljMX+FmA8BeZWvFDBefO0956YEDdi
 p4Jpyg==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0eaa9r-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 21:40:20 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id
 a1e0cc1a2514c-99e0b2d9ba4so3281986241.0
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 13:40:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796679619; x=1797284419; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RnNYMyCFzP0qMY7jfDGpi/k7klNAHA1tddf+Ze2YyIk=;
 b=kIWA7f9kbye+eX+4NqpY5NIyOweCp5/nCzSc5H13d0Bf//XdxBPrZQd7xzQbuB2Kpn
 tczYjcXsNLaWZAZVdiC8Dtb1uSjlc2wrc0rTek+wZvagJRk16KWP1BzQ8i14bZSSF07f
 hVu0zAQW0hShiQm3yOgSz+wTF8sRDE0dEdLZze7HrNROe0nfmjt6gHVa5r8OqXb6N/Qd
 AW3OXsd3pRL6kBvEJhuI6XbcqY4ouALypsKxqXKLouxw9PZfXnjx+MSTdvhR9GMW3uQV
 EyO2I+TbInYTbqg3UagMRsO7UNgIXI7iIxWpx36s0lUzFTcdiCOFVWEWWF0E0RitFm8g
 pGhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796679619; x=1797284419;
 h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
 :from:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RnNYMyCFzP0qMY7jfDGpi/k7klNAHA1tddf+Ze2YyIk=;
 b=siF9QB95pAQfCnwtqX1hWo+PYYoqb338gDCe/pMjAgKXVO7nGFc1GqGlr/pWUmdMuk
 Eft9d0K6Xo1sTH8ZIs84eOHUAzItLP474fRUWNgj5CHvQejHkMLK5jesGl3XeKrPscSd
 kzkcvcx2UBFtHuK/V7AYnfGSwMdNY2mVKupxkHWTZIWLiUdB36rVfarfUYQ8w1ISkbQo
 9oS0lAA79muItoybBRB5qYwHjdj5r3g/Bb7oyin+0S9NyJDwGkQL3HhUME4B8xJr4UDY
 TviGQpk2DhJsmftkH0j2sMPeCqCKrA6vSjWJfAWPfKxu0tO3YurMrVnECI8J7lSdXScC
 x+fA==
X-Gm-Message-State: AB4q+uEp2ZUzyo4CWmBeZ7VKlpAYY4aZa6OnikLPbPcxao3Uk8FQzUIp
 15Rnox9WofO7AHoNZgAtCY9H4F9yZ6IDiquqUHLEOeayQkegz8RfvBEKQEoZ8CAR9i5M/3k3aBQ
 SZlkLGXMqVdOHebiVRVYHTFFIx+X3spWqCpvsaODL2doStUVtv175j+wIyw==
X-Gm-Gg: AZFdTZfJBiwqVdTppYfBk56xQLNiHe+F64029EowJL/IkjekaPQxxkYLL6E/3y4TNGn
 cUY/lCL8Azt2XASdnayOLu4+w6j1pfzK96hwjkXpEGV1dNhRbwzMQLApJhSeD/X5cYhBLhip+AJ
 QKiR41BrUxyv0YD1kaBmbyQ0s8Laf117/fvtxC/Ze1a6L6qwmMXff4nWJFGUPW27sx3fkVJyBvU
 5VP7wdEnJwf+09+eRbTT7SvB1+B1u8wnJGazJN8+mx3TggpDgmrf2rtNw3vBi1lUoi2TFKD1/Ub
 b4FKLMz0jIvoCjyX6Cvk3Blm0wcQovDt6I+zjl7N18afjlvb27aFc6D4AKlcEWUfceLPsWwdDrH
 8ral6y7jUgIZ8nT/e5jv3aZKATb/r023ee1VCIgW2UEqavYrOWYLEwGXvKTq8c7WSwKQIhSOLq/
 lWQ1EluQ==
X-Received: by 2002:a05:6102:4457:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7daec82fe37mr7818279137.26.1796679619143; 
 Mon, 07 Dec 2026 13:40:19 -0800 (PST)
X-Received: by 2002:a05:6102:4457:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7daec82fe37mr7818260137.26.1796679618660; 
 Mon, 07 Dec 2026 13:40:18 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e27sm25359301f8f.21.2026.12.07.13.40.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 13:40:17 -0800 (PST)
Message-ID: <24dfb33c-b80a-49e0-9d64-afefe0fd4126@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 22:40:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] net: Don't assert when net_socket_send() hits
 EWOULDBLOCK
Content-Language: en-US
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Jason Wang <jasowangio@gmail.com>,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
References: <20261119183939.3421111-1-peter.maydell@linaro.org>
 <8128c827-92c9-4da0-8dd1-dd51e509bc4e@oss.qualcomm.com>
 <CAFEAcA8wqNQfOMuTPRCQ3JBtKE4BHB=o6RTQFwO2b2i7Dw9b_A@mail.gmail.com>
 <1fc95e07-bbe6-4e3f-8c9b-1e6c7550f59b@oss.qualcomm.com>
In-Reply-To: <1fc95e07-bbe6-4e3f-8c9b-1e6c7550f59b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: dQUWhU-pRTlSI6neW3CSUysI9g1QGU11
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b1727c4 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=p0WdMEafAAAA:8 a=EUspDBNiAAAA:8 a=69wJf7TsAAAA:8 a=KKAkSRfTAAAA:8
 a=VIveJA4Ybzun3mHxAFsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=Fg1AiH1G6rFz08G2ETeA:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX0m4dqJyMvXYK
 jSuIVGJ3EIhz7E710Wu4q4uNuaFipIxIE4IYLkJuBqBODgkv3NwGXKh37KXLa/rT3k2tOh9vunk
 DQtGnX0lurjkS3s0AuLJfQhCUCmaJ7GSKE90fe1ksyVKRZVJ2ZgwXwel+ZpWhY/48B34d5YyZZF
 yAkwxMwaCY7v/150Z2F+HANa1Iu7NCNfr6sW7BC/E+sHN5r1PI7yKPnsEwBwAWGkh3yvQoR5Jec
 yLyTwg6jSSp2bw/Hcy9AcV+kDXApyvgs4Ku8dNo5Usg/yDed7/uWNwIlG7eGCqIhvuRTW1fz12r
 cRoyUIabCjM5tB7V9a8fKGdJLcJXszowBvoC6Xyj7zEZpYHz9nbPAJTbxLP5j4qeJXke23Hcy6P
 KzLt30T/ThoZdMfLcpa1oElgtKdoR4DLz0h7atIbSmOqzdZdBtezHflt1O4iobYx1zbyuHHHdJU
 cJS9NEy3B1z2GIoEjdA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NiBTYWx0ZWRfX+PqouT6rHHkD
 NeYP2btbzxEL3Trpm+hiSpAZeIZqbhP8lvj5DUq9sofFoyvREkSFflPthI4bdv5tlU2PUSVOsK1
 T45rEpXNH8h0n99gGGJLLiN4cuGZdv0=
X-Proofpoint-GUID: dQUWhU-pRTlSI6neW3CSUysI9g1QGU11
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070076
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/12/26 22:36, Philippe Mathieu-DaudÃ© wrote:
> On 7/12/26 19:45, Peter Maydell wrote:
>> On Mon, 7 Dec 2026 at 17:41, Philippe Mathieu-Daudé
>> <philmd@oss.qualcomm.com> wrote:
>>>
>>> On 19/11/26 19:39, Peter Maydell wrote:
>>>> In net_socket_send(), if the recv() call returns with an EWOULDBLOCK
>>>> error, we continue in the function to call net_fill_rstate() with a
>>>> negative size.  Before commit e9e0a5854b6dc, this was harmless, as
>>>> the loop in net_fill_rstate() would not execute, so it did nothing
>>>> and returned.  However, in that commit we added an assertion that
>>>> when the loop has finished it has completed handling of all the data
>>>> and the size is now zero.  That assert will fire if we get
>>>> EWOULDBLOCK and pass a negative size into net_fill_rstate().
>>>>
>>>> The code as it stands today has this flow of execution because
>>>> originally net_fill_rstate() was inline inside net_socket_send(), and
>>>> so it was perhaps a bit more obvious that it would do nothing for a
>>>> negative size value.  However, now it's out-of-line it's definitely
>>>> confusing to call it in the error case.  Return early instead.
>>>>
>>>> This fixes a bug where using -netdev socket for real world workloads
>>>> tends to cause QEMU to hit this assertion. This bug has been present
>>>> in the code for a decade, but recent changes to io_uring code in QEMU
>>>> in the 10.2 timeframe seem to have made it more likely to occur.
>>>>
>>>> The same problem also exists in net_stream_data_send(), though this
>>>> one hasn't been observed to cause problems in the wild.
>>>>
>>>> Thanks to Alistair Bayley for tracking down the cause of this bug and
>>>> suggesting the fix, and to Travis Frisinger for providing a
>>>> standalone test that triggers the assertion.
>>>>
>>>> Cc: qemu-stable@nongnu.org
>>>> Fixes: e9e0a5854b6dc ("net/net: properly handle multiple packets in 
>>>> net_fill_rstate()")
>>>> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/3285
>>>> Suggested-by: Alistair Bayley <https://gitlab.com/abayley>

FYI this confuses git-send-email:

   What to do with this address? ([q]uit|[d]rop|[e]dit):

>>>> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>>>> ---
>>>> These functions could usefully be simplified to remove the gotos,
>>>> but for this bugfix for stable and for 11.2 let's just do the
>>>> simple direct change.
>>>> ---
>>>>    net/socket.c      | 4 +++-
>>>>    net/stream_data.c | 1 +
>>>>    2 files changed, 4 insertions(+), 1 deletion(-)


