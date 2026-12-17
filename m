Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85001606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 21:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7wlzTlK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JlminAMi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeIrQ-0003xr-1m; Thu, 17 Dec 2026 16:19:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeEFB-0005Pl-18
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:22:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeEF5-00075J-Fc
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 11:22:12 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHFAvkH896499
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:16:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 m1E4j3kOH+iGtpx3TL2t6wJW3eBeHLIclTy0INm2w48=; b=B7wlzTlKZSCHXWRa
 +Yy6Q9l8boxVdHjhs0rJGS28U6PrjZmORfrD7Ttbmc1NVCgSjbmu5n4Sjjm3Umdv
 TxpBV5k5XGtzmF+NUL5PUrOTiWD/oKwnSjViiW1dsVRYLl230HHQkdKynJg1Aloy
 1rQG8/GcODwGjABGBdH6UA1Jw7ojrfCPMl+rp1QlAB5DvYKTHHME+uCuvtxXztq4
 mdZRa3w5D2LL+oiJyKLRR6p5Wbbn1OsqTZRjhSIsSOeNvwOKhlyTkfTzYuMbm7Mq
 U1kr9izA8T3CD062CpXZ7BKhh+QF/WMMbEm389YKIqCKJHxGFoq+wGVWcdzGE7jk
 3ul/0A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmduns3sr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 15:16:32 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9243262d34fso21594556d6.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 07:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797520591; x=1798125391; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=m1E4j3kOH+iGtpx3TL2t6wJW3eBeHLIclTy0INm2w48=;
 b=JlminAMiFEVFQDnlWyZS5GLHRI9NlKBk6ecSkbRcmEkhu6HDcLOlFbfRPHjVdOVyoG
 0qTPLzJ5yZg7a7eO9uyIrcKfuHCZ95L/bQMFh8z88l6yOpEvBlUlH7/E2b9pbKRCjHuc
 TmFKGFNzecQZSoHy4SjBFPfyX+L/tmcymqZvdr6+x4+jWPR0DEPdq/YZSxlLmwpBxMlP
 r8Nw0B5jSFEceTtS3xzKBVmQ2CLbnmcluJj5S71v+PNriDwSk2eBu1ehJV6l01gUpdhP
 lPh8PyPkVAxskZ1kfekRDawSi8sQxMFSbUH0VQY7UP7ypUJyiEd9WQ3qztWQ0UxQTgsC
 BAFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797520591; x=1798125391;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m1E4j3kOH+iGtpx3TL2t6wJW3eBeHLIclTy0INm2w48=;
 b=ppSrPeQYppeJ6pZp2fqhTzmHQfVj5n7LATCoMx+crC+7RDNyHI3+/l/L+HMJh8l3Wy
 j7jf7x852TUpvpIC0ErHde4KWkHaUo3xGROXMJ8zFQUJTiu7mIuOaNo6rli9hDzu8dEB
 rJfQPsKxTKamCpSQMvrHCzOmTvoSHsyKW26g8dvqwWvjLx+NF7TqdDTKuPalewTbP9nC
 06jwyTGQfcX0XbV6ph2fPMxbmFEOk8GofUpkSxkbt5QhC6+8R9bhahVKraajcw+xMt2I
 MrsiZ0jEmoCMhuUc97qGdFbmQvOiYyqt0P4ETAjDngr2sN7z9V33ToO8IKU3Kb9+lyy6
 mYdg==
X-Forwarded-Encrypted: i=1;
 AL+hErHOEx+o7Ci0/0qxVV/EQa4OCkjeORdTecSRrgXFWRvGBjIP8A2W7QX9MuqLou+VUCZGtlONZAWJPwbC@nongnu.org
X-Gm-Message-State: AB4q+uFSIcRLv9ih8gl0KkjYfxc+lTm3VJdIp2DFAl1TPz6LBA4vFAd6
 JlPlNp3UGm/ckQAbVJts88ft7Y0GRVHMjt9HMr7l8J4J57BYmsDT03vBc6BgwGRzuNsL4jtHcVn
 oVzrfqZfQ0my4BV2PdXd9+MY9jJxkfAkc4wN6DUmwGr7mbYkKpbRrReCMOg==
X-Gm-Gg: AZFdTZcLrk+/+BDZ/ByFNUA/QdQ0WrkrHEx8Q8iFCYO754w8ip9kkD5FfJmb7oA6TK4
 ehO8Qx9/sb25VF0Qeahc15wyKC8CMLDEPAeKw9Q0QDsR/UEUdZTZQylOoCO3Z2o/qvIgZP/+i/e
 xcN1YnQQWpdOHNcLeJczGI9clec7s4iYPtMix3S+F+7VKei6gNFkagOW/wg0/6pKthEZz8Cn0Ce
 gGoq73IrWS+rnqikBzxEMPdmZc5Eqo2FhRe/7vjLWfqJYQsXq4kwlnyohgLuH/kbut1czs/XBeh
 Zt3yZN8D8JSZk4VnEOQMwGHtfza6i/cU1NlMv542TaxPguV5UfEGhUdeuaGO2jcQGz9qtmsbzt4
 iHfUV/Y9fkQiybQWkB/Px9EYqq6WIqrTR1Xp6Gw+lBXHqt6I9Nhj4+i6KA1u3ro2b2tUBIPI/Lc
 n+1hNuOMpv5cS1gMK69G4cHG93DdEFnq9rdeOmQanwuGE9OlI4
X-Received: by 2002:a05:622a:30a:b0:560:3c6c:ee58 with SMTP id
 d75a77b69052e-56048d8c17fmr57507451cf.27.1797520591334; 
 Thu, 17 Dec 2026 07:16:31 -0800 (PST)
X-Received: by 2002:a05:622a:30a:b0:560:3c6c:ee58 with SMTP id
 d75a77b69052e-56048d8c17fmr57506581cf.27.1797520590646; 
 Thu, 17 Dec 2026 07:16:30 -0800 (PST)
Received: from [10.222.168.147] (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e086ed9sm46982231cf.4.2026.12.17.07.16.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 07:16:27 -0800 (PST)
Message-ID: <073ae009-30d7-44bb-a320-e8baa46bd4c4@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:16:26 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/11] hexagon: qfloat fixes
To: Michael Tokarev <mjt@tls.msk.ru>, qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
 <6ace210b-07fd-4b14-a896-99e5a514c767@tls.msk.ru>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <6ace210b-07fd-4b14-a896-99e5a514c767@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MCBTYWx0ZWRfXy0liRvnoDeM6
 Tm/02w8MRHCk6zTr/NYpGkfzCf2DTvzpnxHBoQ1f/EpNO66czrJmmJ87hu7T9y8De/VHKcFXbS4
 aM8RGbez+8ZJCoH3KGhO24FiO7aO46Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MCBTYWx0ZWRfX0kNAZU+7UQDX
 9YGW1FLwU1J0F2IP0zuOr8vWw/jwWFpOz0L4iljcb26INJzULgHUjIFEVito2+NFAZzSIKbFFy4
 mAIq/XgroafM+2FOO5R4F5hkewkSNcsnVzj/BCwvvawd7BSnQeJKrYLzOeHHf1HlYWgbunLT9id
 aA0m3NWLwF8YXH8dZXusCks9bN3Gp7w85mJBnzQkAuG2FVccf8zeuyocABhbzR8KZKO+8OeNUfm
 yYKflTlJH/vMzzyVD0lcuest+N6LpvUOO9xnFD7PHdCkA+ylCEn8pS4Z/RAEM0Pd3qkCgjmBjxn
 g8S2DCCv1RT+BEVuA++M+99bLUtq3z2oB4Y+YXHnr8Dv3zgG1LpYG85CCLzeWxAta/CO+ZUrr2x
 Mj65/0LvZrLjn3hj/NJBUonkIS1jranYNN9Nw3ps6DJ2veJarLbeWbImTcb7n6Qvp2rqEOzddck
 tD0st9BepUutGbPC3bQ==
X-Proofpoint-GUID: IzjeB5hn_ok4zQcP7A9S3XaE6v6FuDO8
X-Proofpoint-ORIG-GUID: IzjeB5hn_ok4zQcP7A9S3XaE6v6FuDO8
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23fcd0 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=_Ta6PI_lrfBAAuQhk2IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170060
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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


On 12/17/2026 9:14 AM, Michael Tokarev wrote:
> On 12/12/26 18:49, Brian Cain wrote:
>> When running more comprehensive tests, some HVX QFloat issues were
>> discovered.  The implementation of QFloat has very significant per
>> DSP-arch-revision behavior changes which were overlooked when testing 
>> against
>> only the newest DSP architecture revision.
>>
>> Brian Cain (11):
>>    target/hexagon: fix the pre-v79 QFloat ops
>>    target/hexagon: fix the zero of v79+ QFloat ops
>>    target/hexagon: fix the rounding of negative v79+ QFloat results
>>    target/hexagon: fix the exponent of a negative power of two in QFloat
>>    target/hexagon: fix QFloat overflow at the largest exponent
>>    target/hexagon: fix the QFloat to subnormal IEEE rounding
>>    tests/tcg/hexagon: add a QFloat sweep and an hf round trip test
>>    target/hexagon: pass hvx_fp_status to HVX int-to-hf conversions
>>    tests/tcg/hexagon: fix the qf32 test of qfloat_v81 with some 
>> compilers
>>    target/hexagon: fix vilog2 of a negative qf16 NaN or Inf
>>    target/hexagon: fix vmax and vmin of NaNs
>
> I'm picking up this whole series for qemu-stable (11.2.x).
> From 11 patches, only 2 hasn't been Cc'ed to qemu-stable:
>
>  07/11 tests/tcg/hexagon: add a QFloat sweep and an hf round trip test
>  09/11 tests/tcg/hexagon: fix the qf32 test of qfloat_v81 with some 
> compilers
>
> it feels like both are okay in the stable series too.
> Please let me know if I shouldn't do that :)
>
Sorry about that - I don't know if it makes things easier or harder for 
you the way that I did it. But I omitted -stable for those because 
they're "only" test cases, thinking of minimizing the content being 
applied to -stable.


Yes, by all means - please include those tests.


> Thanks,
>
> /mjt

