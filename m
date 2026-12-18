Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5529D60704C7
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EVirESHc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H990JLce
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xedVj-00044H-Sy; Fri, 18 Dec 2026 14:21:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xedVf-000412-Ck
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:20:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xedVd-0000Ez-MA
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 14:20:55 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFuAec3816578
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:20:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /fRwK9o0DiFEeDUx6we89OCSFpoyth6EYxYf4a616RY=; b=EVirESHceRiv8fou
 ihAABa36H117r/P3aleYzRquEN0nkOs+bhVnPcWdAL0rqXiL8g0FtSQtFlVr/DKY
 mmxSXjYl8+7lpZsGbaXcf+RdSiL4K43QHnPheAHk3/kExX5vzFxn6fZSxc335j9u
 0yvk0jpZmoajhcIOwv1OCmE11UiBnRAYy4ro9ZpGvWf0+xEt+HUjKDXxKkjtDj0v
 +qKdO/VvZTOKw4Pr5P0QXhPXTbJ4lZW3sd82q65avpBdw5wemOqDgErJALukm2eG
 5udtxIYXvFqA5GxQx5YPBMPLrmKUaqalE3DFrj5TndayA75yuYaH5U27yYsVNofb
 au/Q5A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryj6hk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 19:20:50 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-9a186e39401so307849241.1
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 11:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797621650; x=1798226450; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/fRwK9o0DiFEeDUx6we89OCSFpoyth6EYxYf4a616RY=;
 b=H990JLcedUsOOblt1XUyx8wzn9WjtccgmDeY+6EFLlFOHRq4K9kkyy4X7uEmYmTms1
 rH/25C6PiVTz2gtUmwLA0EagmTaYfiJCOzBNN7U8B4oO7ee6gTwZ0933RMpoTHBQrjg4
 AO/TE0JGCrFiuGAMp3gDF4/J7UR+WjE0MTS7pwcSCDnZaHU+tuZlsCNGsLwK62eiMs8X
 D22zTannRjelpA7dn2PKRI0dLK6eYG0C8/2YAlfNBKr3+SYyy2ntrD7IsWQWSGeUIu+7
 4WQwfvOaQqOkGPcGBYh1MqcKG9HME3Liv5Lwlhn9Q5uK+vmLQj8Bl7b4nZX0omsgAN7N
 SDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621650; x=1798226450;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/fRwK9o0DiFEeDUx6we89OCSFpoyth6EYxYf4a616RY=;
 b=j1GwwctbRez8m/cgUltyRNaKPwD9/zb+SxrhFk8CODCRnLBgeEjRQ/w4X0zTOqOhO8
 JljtlLQfBUfP+pGRyXDS1/8iEbuMk/8aZXsjiuHQFSNC6ZuVIgaUaBEQwF+T0qUlvUUE
 Pe0Xga28F2bVQUNF0TWEs+sGRUGuX7VHSGL0j6a+vybeueNqFeYttMiVyuH8ufvjXxOD
 J/Co6Twbkspw4BGGbiYbjTdQ8qaGCcaGqvTpk/gWrsnxq3Ra1bLLaP7H9E7xDsBeHisL
 hZ8wLg8+NMQYYDrGQtRR14x4W1FADvNSdYW1LvpiAySjGLUwM8Kw/B7mStnk86Ff/J+z
 D2sQ==
X-Gm-Message-State: AB4q+uFo95folV7mb8UTZ2+B5AcOznGwtnV8p/W4Keo5ogk0WW2Jo9xi
 AvHTkXXOu4cjIBavuJOqEeSd4lvGvqhDU6lvNKFDULSuvyvQAvBt+H3CNUzRkeRN9SnH7ffrhuh
 f6aTUMzUQkWE69FTPBZpuhOGrI4Ni2rcGFA0iUcCx6peA59nWDsaVAYKwQw==
X-Gm-Gg: AZFdTZeSS6IfoXECktNMdVRuFO/vO+w4Rd765G/ZRju0qmYrkul6wl1/ZgP24IVDIVa
 xoDXgEVzKeOWpjL5DAnecI1wvEfvHLpfx0zBod9EJfFOSQG2EQc/Oag2L0p1xjBvXToOyZn3ca/
 kKPiY81s8eivONLspiiyQvjiSrvb5N0SleZtDh29owy5LqMaMNBzjGuJyM1Vt37HlMmQXFedr1t
 GBVsn+vyW5p7lNQPBWqTNvseo/3FCkjYPLgKWCMbDvdj6ZMvOdT7gpxOR6FCUyVxTdSWJBpsQUc
 +6A/Mp0IEb4pR2k2K9jsLcLMzucWj72DmLGC+im8Rq4j1MYdj33rwNj6LaddPBBucj+IInEH1qJ
 r48wKdgj7znKTkGiCp2E5AupR32JI5a6//6CSDTt5kbDeZ3TUW9G8HjKdzQ9JQdGjJS1kLuqeM5
 xraBLm94A++c4DEMqyew==
X-Received: by 2002:a05:6102:1487:b0:7db:1d13:9705 with SMTP id
 ada2fe7eead31-7dd7cfc6189mr1103014137.24.1797621650070; 
 Fri, 18 Dec 2026 11:20:50 -0800 (PST)
X-Received: by 2002:a05:6102:1487:b0:7db:1d13:9705 with SMTP id
 ada2fe7eead31-7dd7cfc6189mr1103007137.24.1797621649446; 
 Fri, 18 Dec 2026 11:20:49 -0800 (PST)
Received: from [192.168.69.208] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e60bsm20320057f8f.11.2026.12.18.11.20.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 11:20:48 -0800 (PST)
Message-ID: <15950628-e9a4-4ab2-b6e3-c5b0b3c2e6a3@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 20:20:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] system/dma: Document dma_barrier() and the _relaxed
 helpers
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>
Cc: qemu-devel@nongnu.org, Mark Cave-Ayland <mark.caveayland@nutanix.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>
References: <20261218140832.4251-1-philmd@oss.qualcomm.com>
 <20261218140832.4251-4-philmd@oss.qualcomm.com>
 <CAFEAcA_KZ1o9LbDUaBMryLypvwu0EawRpA-EX3uvH02Uc4Oncg@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <CAFEAcA_KZ1o9LbDUaBMryLypvwu0EawRpA-EX3uvH02Uc4Oncg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: pgvhwK_JKrtuzF0JybEA2KrSMf1zhhFk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3NiBTYWx0ZWRfX0fgRu2sA8Wvg
 k/8vsKMGyil6Qs0lH7tCEDbmX9+hpcqN02+ZqDlsvY7RGXDF829N8lcNPQLfYnx87tqZcqLeNrj
 GGua7y8AZO8Mr1ETo6JwLYH+HC1fmyqNQjf/jqb8c/ZBpT6kWsdDmDZNI7vLJ8bvHE2SLegdeZK
 uWtMy2aWO7oZNxneDn5SscwJ6r5dXQ0qPQmqZqq7H2iOl/PJB+6ssLMGEdvMHwq5oaracHejbf5
 AVjfpujI5Hi3zuY/2Giw00+L1pyPvx+XMUW6iQUJTzmk0DeSKYXANAV4aRafTQd2B98/ZNTOKVg
 6O0yCDZ2QGfRo996CeqzmGwU196FoGCQVbw0Xd8vhsLjdHZd1LfcQGFnhrjaOajlDIGa35vpucV
 ooa7kJ/zfR2vUmYUzq1NG6hSS73mfgkDXSkn3sKzfA1E+P//NTh5UlijWmMoqYvBHioiY0pHwOq
 9ldoPbhIlqO4vO20kbg==
X-Proofpoint-ORIG-GUID: pgvhwK_JKrtuzF0JybEA2KrSMf1zhhFk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3NiBTYWx0ZWRfXy2wSpkeTgU7E
 3YSuZxFZnCDP36G0WZ+83fbM0NDM6y51hszcNZO+I5iT2lnZ14okhucub/iOZziVBuUHoE8S1zt
 D2ZuIdCWXKQq/ft9adQTLTUIfN5LeGc=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b258792 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pJA19T8FHwFZSk0Tut4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180076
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+Benjamin

On 18/12/26 15:14, Peter Maydell wrote:
> On Fri, 18 Dec 2026 at 14:08, Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> Add kernel-doc for dma_barrier() and the dma_memory_*_relaxed()
>> helpers, saying that the latter skip the barrier.
>> Note that dma_memory_set() calls dma_barrier().
> 
> The big question I always have about these dma_* functions is:
> when should a device be using these, and when should it
> just be using the address_space_* functions? The difference
> is clearly something to do with barriers, but what is a
> "dma barrier" and when does the emulation of a piece of
> hardware need to insert one ?
I thought it would be simple but I just opened yet another can of
worms, as usual. I now see in your request in b7ecba0f6f64
("docs/devel/loads-stores.rst: Document our various load and store
APIs"):

  487 **TODO**: We should provide guidance on when you need the DMA
  488 barrier operation and when it's OK to use ``address_space_*``, and
  489 make sure our existing code is doing things correctly.

In 7a0bac4da9c6 ("Add a memory barrier to DMA functions") Benjamin
added barriers because "devices run concurrently with the guest, so
their loads and stores to guest memory must be observed in the right
order.".

He also added the _relaxed() variants (to skip the barrier), with no
users. 12 years later I unknowingly added the first use in c9e0b9a59ce6
("hw/char/goldfish: Use DMA memory API"), doing a simple mechanical
conversion.

Plain address_space_* have no barrier, and the code comment says those
callers must order accesses themselves.

dma_* accessors are address_space_* plus a full blank smp_mb() before
each access. Nobody has ever written down the rule.

So removing _relaxed() is easy. Writting the DMA barrier rule is not
(to me).

