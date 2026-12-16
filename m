Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E0D606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nd6tXns9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DIyoYFIj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdoh6-0001RU-N5; Wed, 16 Dec 2026 08:05:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdoh2-0001QB-O1
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:05:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdogx-0005PC-Qa
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:05:16 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBbfZn900131
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:05:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 eLJNvnY2VVhF7obDAn1ukTqJNH0haM63TpsQM49FrVY=; b=Nd6tXns9JZ3iQmvx
 faD2A4gw29wIJY63G8kfulIIxQeDws8uj5T9mBvfQIHAwvUBcLomySb64qHdjR3A
 soNshGOzg4baCCRCU6UcsslVKeYNsFumMX8UiJa6LB9yAaLHQHsTOupy5JHmfSfu
 YMirKW0cC3B8hfZbyZ5mNMedu5o9AQ2L698JTsAguO01jFDWSWXltKKhKlnQgQXQ
 YZhmutVy8ahQYwIcYHYSUzHDXuQ8z6OP6UDY7HMHbsNTQlaRj3ZDHHErczIjDjp7
 s++3S0xr2d4Me23Wrp0gmmniEd09BdkO2h69ia2mztAcii33DfyCUl63PBHMO6eh
 IMdj5Q==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sx3d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 13:05:09 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7cc06b9ca9eso226783137.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797426309; x=1798031109; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=eLJNvnY2VVhF7obDAn1ukTqJNH0haM63TpsQM49FrVY=;
 b=DIyoYFIjMGfB53SrFsXpxh4QHoCw8ZcYGIzftTYMl0Dw8opZQWzy5v5XWY9jOS97Pj
 rzv/WsiwY16Y7+haS21F+FdzziPC5G4p1x6q098ZNPoPwLCNSU5P0rDAtyd8kXa81NPQ
 wpVmomLRZaVStOzHIzvZn9/UFkWWoyzmUaXqnQf8SvBBzfd7Hs+77u4OUwKlrUt0OIxy
 6IHAx2n2nCbYxlxXaX5tI62du5hffgy4BlC9lhXqBWs2954pJOy74ChKi2r3B1qRJIyw
 FYkCxlgmmfCmk7BuM34n3RsynIRIlfSXaDq01/a43Efocn7ErWlPoCOnuF2Hj2t3yf4o
 CerQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426309; x=1798031109;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eLJNvnY2VVhF7obDAn1ukTqJNH0haM63TpsQM49FrVY=;
 b=boEZ3LOt10VwhpdIvfhnHamB/ocvZb8vuwkiYtlfxa/G9lVIJ4SCWeiuUdH1QpDx9U
 6PWzqgNjEqr6HxWC0TvIgnmVn4eXkz1zoUDGLgti3k1wN2msq2kkhcfxMbkOQD7qspY6
 5eeblBXLXk793AerHlv0DK10RBHy0S5HKc6dcoXqZEQ1f1CYl2p/RsS2rvyA8Gz67tpT
 OVI5leWtAhh7JE/hPxZpmjaHm2njwxyshEktmptrmBBnpBbTwSe0pmM4GUXeBDA1PHEB
 Nda+wIPt7hqPOhiLZB0ULmzepfM++1fCYOuHSJ9etzGRSul/kRxLmbiTmompQ3MOWNUy
 djvw==
X-Forwarded-Encrypted: i=1;
 AL+hErECn5s4OWLvTXUnxqpOMDxvO2bnOea8k33S/sRHswyZNrx1wCV1qK25GQNeM9sl5aGZJ5ni9kw02aoa@nongnu.org
X-Gm-Message-State: AB4q+uEeKeMjTgUpaRDNt8nxhK6uJgEDKxq4JWo9NBnhH6kh6RQ5xQNZ
 MOco6VRtVVWpLjyaP5h4h94kywUnZm1l3Tinenih94s9I/WtoFs7jtsg0e/Ia3o5J7s2AKxof+p
 QRAwO7ifPub/A6ItDB8AXYjn3Ei6jWEEZJHEzo9yRp26myhqbUd3NVnShSA==
X-Gm-Gg: AZFdTZfp3VpLembyiYVUxVzxbA3lPjBFyhmYFYPmrbyxkdBnSsl77CvhPVUak2CbqxA
 PUzPpXIRCh0YCYK49Xv2HR8W4SMwNf90v1IyJksRzDAQ5GJ/GSHkFm4aMj55ZpWAWoCa7XiLWvh
 b0PB5kauCg579rK9+bGtdQ2atmDPbeVzWkj5xsfSbztM4kr0hYvWGGP1ZxdkMLYlzsz2Ql89QVB
 92L0PBr/MXP18pY0W0YEw2jksKwwTIX3UoPyzelOHtlET22/kGA5hZ1g9KEOymcGykGasTL6hJz
 cLsKghuJIuFOadOWCMkmwaa7uHK7aNaOYkWTzyfDOLwvXJTfpXB2C3u+q5Dj/E2YrKXjepNWLS+
 VlZJDTCqbEPawo41OT/NbucJH3WZKqv+ji36K39cH4y+m+CKnSZCHQe07ejGQtTSEI6DjwhWV3U
 BouArzFgkZtLetEVodQg==
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id
 ada2fe7eead31-7dbd2593a58mr603430137.20.1797426309224; 
 Wed, 16 Dec 2026 05:05:09 -0800 (PST)
X-Received: by 2002:a05:6102:3f16:b0:7cc:1ace:fd06 with SMTP id
 ada2fe7eead31-7dbd2593a58mr603384137.20.1797426308783; 
 Wed, 16 Dec 2026 05:05:08 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfe1070sm149435285e9.15.2026.12.16.05.05.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 05:05:08 -0800 (PST)
Message-ID: <1821f470-6283-4915-8f0e-c0520e7a4fa5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:05:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/15] hw/dma/pl330: always create an AddressSpace for DMA
Content-Language: en-US
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Chao Liu <chao.liu@processmission.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
References: <20261208225801.1458801-1-pierrick.bouvier@oss.qualcomm.com>
 <20261208225801.1458801-4-pierrick.bouvier@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261208225801.1458801-4-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX//y/e57pnRHq
 zeS42jU8Mm+hSmTDkkpSDyTnicDghbTE5e52wnemxMBNHLw5KcSDVUNBUVq/6q2cssNsDIfFtJ5
 2yJW0SniyEBKAfTwUnK7Po0zRbiSB0anOZvBwW3w80SnZx9WhCl7EKMTGQuRQU05eMLYl5pS4jU
 cLEGw2Oe9r2zn1y9oL4S5v1sT1PMg5SpYMiC5zyKoBKNTI4ofxmTftH02Rke4+nfxA5RatWj5Cm
 bgSU3WEQH1jVVZ/jgjJAXG/4yuUH+qEMo3Gde370s0h3lkGox1TPfR/h4luBaKGloMShJlHUbVb
 1QwQp4AVBe2qquhHbn9T5PVUyRycfY4Q7ED9lCYi5IzVDG6WvfqMKJN/D9g88j+wmm7h04RqZuX
 MAGk4M3iQhcxUgCoAWiiOSwNpX5APgi6K6WjGTFxyjKdWgpf3lKKucNXxMTRNuwweO/QkmJ9lWF
 vlHdNtZiWq7zVHCLvug==
X-Proofpoint-ORIG-GUID: 4qFWwR4PexXPL5J_oGfdOhOfrH1nXPTX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX0G0f/7LBgVWd
 giOaS4Fp2++WU1/UfsfJj6qu6/uceHSeRIcmNydyqVxC8P2aWf9oiIRzfji9yHBiCHY1bkoeaDz
 kkEDDnQmexu6DnoLFuxKnuBM8JSPBCg=
X-Proofpoint-GUID: 4qFWwR4PexXPL5J_oGfdOhOfrH1nXPTX
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228c86 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 8/12/26 23:57, Pierrick Bouvier wrote:
> Remove the existing optimization to reuse global address_space_memory,
> and always create a new address space from mem_mr.
> 
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   hw/dma/pl330.c | 26 ++++++++++++++------------
>   1 file changed, 14 insertions(+), 12 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

