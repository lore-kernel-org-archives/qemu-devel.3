Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8774606A331
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=efoA7clb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WImPD6qm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY50S-0007Ph-72; Mon, 30 Nov 2026 12:17:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY50Q-0007PN-P3
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:17:34 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY50O-0006Xp-Kq
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:17:34 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjxB92556731
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:17:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RTLjVhQx36My2BwSuDnz/bubEArYhxlr9LDeIeSnTGc=; b=efoA7clbZu5yHnyt
 KMD3jEEhlg2MKlMEqexIh622NkiGWkFgHBIJS5iRlRuZBIy/8IKlT6MKwzomLARe
 l2vjEcai4rXglIG7+bZJ4KQSEzVIbObbbuyiSDKEjVL9nMuh1k4l1E/f5srt51wc
 mJh3UnXh8T2GlVhQ1nTCYDg+jSmgPLQ09hueE8Gi1P60Dek26YSk41PURVoiA9c8
 FVQOsUHBr3H9F7Dn5B0VswggNcUe08Tnb6rXb5VIvp+LvstUq3SW0tagVN9TdW3u
 16SvK34q81Uzz314ROt4s0w1P0JwcFgGnDMmNT6hI19BX8aPrrLQxw67A6101/AU
 Cdw1eA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wftc3q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:17:30 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b592e9841bso8205411c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796059050; x=1796663850; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RTLjVhQx36My2BwSuDnz/bubEArYhxlr9LDeIeSnTGc=;
 b=WImPD6qmD7CpVVRPPN5Avq85s8mA+quRPmUcaimKg0mb/OVqUH8SqMvqMykBft6Ha7
 zi6wPmdYvJyduCMsY5sQHZgwa7tJeZOMcbvMlZAKG+MekTiwrRj7jW1thZDwgyx4+Fg5
 iwLvm2EJwDCa+XxdZvbhGWQcIwYC8jlUuilYD+HP5pTYB618xP7zMbyvz/JSaW+6YVUa
 S2YDDP850eFpRDvzbLqep3WtG9XbVzmlQ7YVIZTeS3i1RRZqZmjZz+l1Z4Gsj6nTouDo
 dn4kpcV7YUkl7TZYftDzYDeAn0ba8afmn5/Zvr74lpEI/xox7ub/gqm9z81IsRopJvrB
 JUNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059050; x=1796663850;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RTLjVhQx36My2BwSuDnz/bubEArYhxlr9LDeIeSnTGc=;
 b=D4H8ysn5KHcxclC3vdPY8cfDPRj51enCl0m+m1MI3raYYfCvORYWqzSsI/IQLn1H47
 Wz7KoOdavZCmF+EsDPuBpj7LjbkO6RgnLhMHNa9Vgv+3AX/jLhGFwdzdYNFlVxX8KCeX
 1YreTW+nideulX+kvemqmqixUsq/U8TsIwgjrCTvQEEoe/x9JmJbV8+DCKHG6RDzCcOd
 DGtMUStu0TtbltqAwYXuzaIli1JbuZ5j8ZfUau874R+zMMQTLPB02icUaJA+H2vYy/WB
 j80bzrpkHhV6vqoVjQ0hZq+i9ekCq4xlbDnqFfdMM0UM8YwwZm0JFPcFRuFS34rp5VLh
 M3wQ==
X-Gm-Message-State: APuU4Z8RYnlMzIh3ONtO/kGVY41od2FQFhcz9g86MUA/46xwluudV/Nq
 MiUL88M8GRbsHWuigpzDP7inQLaMy7v6YVvjKZmOfV3oB2D8raZYa7Y+sUyFH9torKghKnFwZu5
 ijPzOHjUb/ozRWpindC5gKHi7NtPt8msCQeeZqaJRpOW3M1i836VTnpULTQ==
X-Gm-Gg: AZFdTZec1cqBvMEnuNfN3bwxaYpLxIyAC5IySZARNELCTGQMxhf1471S4toqPD+OnJ+
 QAMPTY/ZheVRCXVfBEd7L1M2kTuCP0rQGFBCunsYoTXFJcPX75SDlkOe5SG/EAsKtGDvMXzd85M
 5YgKL+/YAr0BtuBoWIBnRaQmjZJzofwsjhaUEgrs0ysWLEajiM6q++sfyXfMsqY+utZhsj+rkkR
 iaw1aLpOhKaEbbGoTHQX0yueJkF1eBGCQLlJB31X+vjAxN41T0yQBwzJFkgkhzam8VEA5Kdrgc8
 NMWTzBXdozyQsC3Cz+xRUoJT5cTmzB9ruDvUDFm6sm78kTC1Gdq94ybIdydn1Do2AsIK2haoXYe
 +AZUeIFR9VUkbLaB0DorThvKyYDgjBXnDDI/3jKcAmC/9FgvR04qKb7OQ1X/vuMGbwesnXxf9WD
 ryiRLot7ohoTPGYLtBDbQTxUf5b9sL+Bg7cAAHxKtqAIs=
X-Received: by 2002:a05:7022:ed02:b0:14d:cb67:afc4 with SMTP id
 a92af1059eb24-1b55691d6e4mr33416098c88.41.1796059049410; 
 Mon, 30 Nov 2026 09:17:29 -0800 (PST)
X-Received: by 2002:a05:7022:ed02:b0:14d:cb67:afc4 with SMTP id
 a92af1059eb24-1b55691d6e4mr33416076c88.41.1796059048789; 
 Mon, 30 Nov 2026 09:17:28 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b56ef9fd16sm74503536c88.4.2026.11.30.09.17.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:17:28 -0800 (PST)
Message-ID: <566af252-f4c8-47fa-b2a2-1fd261c75fea@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:17:27 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] Fixes for 11.2: docker + plugins + gdbstub
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
References: <20261127165953.51257-1-pierrick.bouvier@oss.qualcomm.com>
 <e4f08428-6955-4ba7-8289-af78646e1faa@oss.qualcomm.com>
 <87ik1e45ib.fsf@draig.linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87ik1e45ib.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX1iedlocH8Son
 q6zVk43Y516lzcvl1leYwEAd+UG/cYt66u5BAKEmR/k9GrIDSpWZC3lhLRsmliuQZb99EIr7vIP
 B/Qq/3hrjkRRxRzLlNA9xc+qcdUHPak=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0dafaa cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8
 a=m2Hp5TPuCm4CNNxIW7YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: bYJ368_yP2i_HnuR2QAmX6ZvuJTd4AM2
X-Proofpoint-GUID: bYJ368_yP2i_HnuR2QAmX6ZvuJTd4AM2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfXzD7UfD5AvyIA
 Y/HNHlkDVYRhWFJPgMvoIU2F5vusMFbrorDSEtNb4X8xScKKFJNL2JzlfkT4X4tCRppnKWLW0Pp
 9Rn7xldtmAgxZCJz8bxFZMKhYKZoJb8nhenMTY8MuCHUzkKlgbFaTpTeVP6JCsa9mdiho3jOQBS
 AXV1nz0AtlpYBTRn1R4jPdnLJkK81NLfX/elAb4NtHuEZR8C9kUN1FrqsuGpiwz7UrGofpYnAOG
 Ic3usftZCAPkuJyfmwF08E9d46kVQDLjDHyGLu2j8Dx8LE+CswKyqa52dmHCQl42GAu3P+7kRvC
 1bT0XlK42JWW37pXwDrwY7zsDCoirDKlMxTsqngJ7vRX4vuN734h/ube3XH7kmY6fGLzqpOUe/a
 h1au+knB1eze09cm2HXeDWUZ/rMt3GynHXh68/yWY45vlAsG37RnSKUUcqTlQDpnDbi+PR2WX3L
 zj5yA1Yii/Is9rBdauA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300068
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 9:02 AM, Alex Bennée wrote:
> Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:
> 
>> On 11/27/2026 8:59 AM, Pierrick Bouvier wrote:
>>> The following changes since commit 9751c62358073580cbf330a4df22077a7c6a407c:
>>>
>>>   Update version for v11.2.0-rc2 release (2026-11-25 21:39:27 -0800)
>>>
>>> are available in the Git repository at:
>>>
>>>   https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/fixes_11.2-20261127
>>>
>>> for you to fetch changes up to ff4c3cf7ca6afd7f3da1a011be304f897d2d5fab:
>>>
>>>   gdbstub: reset supported features on Supported request (2026-11-27 16:58:43 +0000)
>>>
>>> ----------------------------------------------------------------
>>> Changes:
>>> - [PATCH] tests/lcitool: Switch to a newer version of netmap and check (Thomas Huth <thuth@redhat.com>)
>>>   Link: https://lore.kernel.org/qemu-devel/20261106063103.21061-1-thuth@redhat.com
>>> - [PATCH] contrib/plugins/uftrace_symbols.py: ignore warning reported (Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
>>>   Link: https://lore.kernel.org/qemu-devel/20261118021020.1253822-1-pierrick.bouvier@oss.qualcomm.com
>>> - [PATCH v2] gdbstub: reset supported features on Supported request (Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
>>>   Link: https://lore.kernel.org/qemu-devel/20261105075346.52926-1-pierrick.bouvier@oss.qualcomm.com
>>>
>>> ----------------------------------------------------------------
>>> Justin Sapp (1):
>>>       gdbstub: reset supported features on Supported request
>>>
>>> Pierrick Bouvier (1):
>>>       contrib/plugins/uftrace_symbols.py: ignore warning reported by llvm-addr2line
>>>
>>> Thomas Huth (1):
>>>       tests/lcitool: Switch to a newer version of netmap and check it out faster
>>>
>>>  contrib/plugins/uftrace_symbols.py     |  3 ++-
>>>  gdbstub/gdbstub.c                      | 15 +++++++--------
>>>  gdbstub/user.c                         |  4 +---
>>>  tests/docker/dockerfiles/debian.docker |  4 ++--
>>>  tests/lcitool/refresh                  |  4 ++--
>>>  5 files changed, 14 insertions(+), 16 deletions(-)
>>
>> Disclaimer: This PR contains one patch for gdbstub, for which I'm not an
>> official maintainer.
>>
>> Despite multiple pings on v2, I could not get any answer from Alex, so
>> sending this now directly, as the fix was tested and reviewed.
>> He reviewed the v1, and v2 was a small fix on top.
> 
> Because it's not a bug fix so has to wait until after the tree is
> re-opened. Please don't bypass the normal tree next time.
>

As mentioned on the thread, this is bug fix.
Please check the commit description and link to gdb
doc, any gdbstub implementation has to honor this behavior.

Regards,
Pierrick

