Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5037B606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=psEHjoNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R/dDqfSE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4z6-0006aK-NJ; Mon, 30 Nov 2026 12:16:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY4z2-0006Wm-UD
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:16:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY4z1-0006Qb-3C
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 12:16:08 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFk6Sp3208925
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /ToVcCKS/zmE6KtOKUp0K+1/7h/65s9AvlpMfNMF82U=; b=psEHjoNiZujwmtux
 NlxXTUBXnrSnX4UWSxgOC8OsBqXeLyolFB5ducAHYjAcxlkavcoB9lAZbDwKBjDF
 DKMASm4NzFMc/Fi4A+iDXzbdBQBt3+Qi+3qM1X0TBoyYdTxH0w5W2m9HBN1Cy7FC
 wm7n0ECLYLdF6lQWmdlqU3A3ERpdLXnLcLuI3P/O5EEjimrud3hYvZ+WvyJF1ILZ
 oDyFVfWUfU5sFfKAITd+/j78AIiqRIwq7p/2CUx6k+KezWptl39YNHREFYRmDbrv
 vIUiPrsJZP/38Ck15c9NGw4gHCCyjCpJnek6hN5/5KHZlqjElCGeSWFUrdEwfBy+
 BU61dA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0sxcp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 17:16:04 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5b2ee674cso1671203c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 09:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796058964; x=1796663764; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/ToVcCKS/zmE6KtOKUp0K+1/7h/65s9AvlpMfNMF82U=;
 b=R/dDqfSEa6dk6oOB8rUQCvhise4r69Q6n+hBqNMW/fwxwvHyTBQZLG4JeIJXTTeNOv
 VcZ57eOHTD9p2CP/0ZO4OD//Xxpa786fe4YjZ5g9iNnUBrQhircbSttxQs551mwHQf6D
 JU5mJz3BemmOMg9SREkMmos/oEkXHUfdfN7zZog04+SVKHBAWhO1t2PJ+ZczW2ggBsJm
 W7it/uCUrceiu5CFvsbq9fqLVRmdYvZRstNObCfAcfHXZrGdGYcZhE1Ew2fF4IjpJhwS
 o6fU5AfJTZttrXDXVyFkkTvp75PHgiMKtlY82bfYf7WujLGYSaN1dYesYd+uptbFC6pA
 q5mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058964; x=1796663764;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/ToVcCKS/zmE6KtOKUp0K+1/7h/65s9AvlpMfNMF82U=;
 b=Qf8hSWq0142NDPW+ERwp5bB9aEnnPjdfm9djf1tA8zP2TKWqq7jZ1viL8gF4HjUwjs
 HStO0gT4r8iJYqSxrIiNyIXK0XEpfgfNOiLkk5nYrrv9BsM+mhZtAS9MoCekl0sb9Su+
 51oLvIpG5JkjCICu5scldCrF+dtMAVEwvXvSk9pohDOkSNOVU5fvG8lPc5jlGxKX2Li0
 M5DVj9IIu+wemh5+rfHtSdcyvbHX1TXLXbuyXO3hmZlAtGN64eqiUVOFdbjK7DWrgId+
 4G1KE+LLjd2p29CRtxIKMuJsIZhB0ZZpKGQagCaddR6SYx4APrZP/kIMzUO3OKymPmji
 +nBw==
X-Gm-Message-State: APuU4Z+RdiE5+DzujC00c64FOR7JsFaBbLEbFKYG1MCkBH9FvsaeVk4i
 yJ915ztjb/ikWKHiA9o/7ot+ufk3o1EVK7ijnTk/hS2ZghWj49Do1H/dzBQg9sR+sSaPg3tSBid
 V4CevteXuHV7Mb1y4fiLlfsej2nntIHZpS5qAdMzI2qaVSrpPWhm+vbuU6A==
X-Gm-Gg: AZFdTZfqfSkS4UpNeKxQQZfRmrBGQ6hKeJxBgiwo+FnJwFDG7KQ+QxqT5hzKPUXGDJw
 64qsadK9MiFjmeaRmujgBZMuy4dxc8pJt/k0pLxCPN9rnqS42FjRHwOLv23/mOgQhsQrmGilwiU
 nW2m9Uw0BprnZ0WkqJHWUoW3Tx7K2LOz0+lATuWL6wLiV7I9oMk9FtjxXogMFB0Gd0UTtlC2aMA
 szfdaGBERveAfWMesx6piO2J2TvTZQmoLahzHPjVVWS+/mL/2sQbkBQXUdbnkiMUgLdFq3gFaFI
 6/OhLQ/gEe07vIzFnWsFzySbqaEYwMgb1FEchpbowPsFwHK/PmgLzvH0LdbLj7lOGewHpl9bUXC
 x/2t+xS7s5v9BjDSImvBs9GT6D0gpVLyFRTzqFkStWd9YLK+AP442gPPbHlNImvUGzT/3nJBHpu
 jUoAyoKRZ+bo+tzrzvqOjgJmOhzX5vfO+iVZ3292bLrbM=
X-Received: by 2002:a05:7022:62b:b0:14d:3c0c:79e9 with SMTP id
 a92af1059eb24-1b55686d67fmr45258468c88.11.1796058963719; 
 Mon, 30 Nov 2026 09:16:03 -0800 (PST)
X-Received: by 2002:a05:7022:62b:b0:14d:3c0c:79e9 with SMTP id
 a92af1059eb24-1b55686d67fmr45258416c88.11.1796058962894; 
 Mon, 30 Nov 2026 09:16:02 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5567e2bd1sm76651625c88.3.2026.11.30.09.16.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:16:02 -0800 (PST)
Message-ID: <74f03971-79a0-4ce9-a3c6-6f5c2488415a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:16:01 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] gdbstub: reset supported features on Supported request
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>,
 marco.liebel@oss.qualcomm.com, brian.cain@oss.qualcomm.com,
 Justin Sapp <jsapp@qti.qualcomm.com>
References: <20261105075346.52926-1-pierrick.bouvier@oss.qualcomm.com>
 <e8a77bc9-d012-4aea-90c6-cebc00877188@oss.qualcomm.com>
 <87o6b645k1.fsf@draig.linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87o6b645k1.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: zzao8Phgd2c1IjdC7R1Qx_GAdcS9HvWv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfXzWOwBkaPFHLO
 R4lmR4j3cOZ5sEeLVvyHJJC1UMxkMb2yeOAkPMnZ4gHN8ZyIbIarB6OX01cDFOuIiW+nccuJfFp
 HQrIaiujrS46rRV6hkQoP0JAiXxn6JI=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0daf54 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=CCpqsmhAAAAA:8 a=EUspDBNiAAAA:8 a=vHaiGEMzMB04Gr2Aw6cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22 a=ul9cdbp4aOFLsgKbc677:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX5ljyA0Msgu2p
 MIy4FuovzzpWPgEZZWmI9MKdTrTFVYhOjwmrBImt+5V53/H2Hdwlx8kxP0jP3HJS/f+7NmgpPV1
 44UL76eAo98QUbYKlJdBGwJU4ad5X2qVg8H9JCY2MzyPvWF9W3daEGxxoK6nLNzwZoER/xwgNFf
 YpVq0kjD7Xp6RT7Ukk/n+fQHcJpPfRiY0S9q5SCi2FAsRfBrTddTxOSYEAFR2LW124xRyum4Qvx
 V5zoPXroc8bHEquWBL7Eq+AVBGsjvNwXmy18EsEv7R+iC4bD/rPmg3ghhBNsl1/wkBaGKUk8Foz
 7xJN3QUs09/9u9+nhjGMzTv1pOxH0N5qpcH3buLBaml1ykjDfq+zE3oPa7Dxe7TlS7T8uZ2luch
 04yby8YVVnGYh0NwOoktL+s5KQVQUocPAqjBis056w/yw5x/5lvV6x3dVFzvGn2ZlKI0MN6Id4j
 DCBSk4QetZsfCWKlYlw==
X-Proofpoint-ORIG-GUID: zzao8Phgd2c1IjdC7R1Qx_GAdcS9HvWv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300068
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 9:01 AM, Alex Bennée wrote:
> Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:
> 
>> On 11/4/2026 11:53 PM, Pierrick Bouvier wrote:
>>> From: Justin Sapp <jsapp@qti.qualcomm.com>
>>>
>>> https://sourceware.org/gdb/current/onlinedocs/gdb.html/General-Query-Packets.html#qSupported
>>> ```
>>> Whenever the stub receives a ‘qSupported’ request, the supplied set
>>> of GDB features should override any previous request. This allows GDB to
>>> put the stub in a known state, even if the stub had previously been
>>> communicating with a different version of GDB.
>>> ```
>>>
>>> We exposed this by connecting to gdbstub using a gdb client first, and
>>> then WinDbg (EXDI) for windows kernel debugging. Since they both
>>> differ in their multiprocess support, this was confusing EXDI.
>>>
>>> While we are here, fix the same for fork_events in user mode.
>>> Simplify control flow to always call gdb_handle_query_supported_user.
>>>
>>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>>> ---
>>>  gdbstub/gdbstub.c | 15 +++++++--------
>>>  gdbstub/user.c    |  4 +---
>>>  2 files changed, 8 insertions(+), 11 deletions(-)
>>>
>>
>> This was merged into master
>> (9cda597a1a3903d090e8e55e23f5b8a859da88ab).
> 
> Given we where in freeze I was waiting for the tree to re-open before
> pulling as this is clearly not a bugfix. Please don't go around the
> normal maintainer trees next time.
>

This is a bug fix. Please check the commit description and link to gdb
doc, any gdbstub implementation has to honor this behavior.

I didn't mean to go around you or anything. I've been cautious and added
a disclaimer in PR saying that I'm not the gdbstub maintainer.
After 23 days of silence despite two pings, I can only do what's the
best for the project at this phase: fixing the bug before the release.
It's not possible to guess if you don't want to pick it, or lost the
email on your side.

Next time, feel free to drop a message "Hey, should we keep that for
12.0? It does not seem like a bug fix to me. Thanks", so we're on the
same page 👍.

> Also check your tooling because it should be using Message-ID: instead
> of Link: to reference the pulled thread.
> 

Interesting, I just use b4 --add-link, is it wrong?
I didn't find any information about what is the expected behavior from
maintainers, did I miss it in our documentation?

Seems like some people do one, so people do the other. Personally I like
the convenience of a direct link, which convinced me to do it this way.

Regards,
Pierrick

