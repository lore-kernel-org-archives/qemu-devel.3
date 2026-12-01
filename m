Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8573B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 21:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W2oVwH1B;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mdu1pqj4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYVgn-0005ff-OM; Tue, 01 Dec 2026 16:47:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYVgf-0005es-6N
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:46:58 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYVgd-0004Gv-1c
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 16:46:56 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1JfoZT2352169
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 21:46:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +sPPf5ZmPR9YEI4vbeAzQ/A+pXkJC+qhYTpNh1Pq3bI=; b=W2oVwH1BIR3cd0eu
 BeYXcEQMe7bzS9tpAaRg10ll4P9MQt/l2Wijei1OFgEbWIhLUCA98Ousj5r7arm3
 EoG6YyqmBalf/aYabCPjXxB7aoAGtSWodKy4jM+u/36oskhMyIzT+3VBvO7jMMo1
 HA9zGc47mziKORq0UcslzJq3ANMJ9+uP7Z41hHEZCBEcc2pA2Jwlo2nroDnQ6mJd
 hY7MdlQlPY+2GM634wfqcFivmKLgBnZWA8PTgXKJP7z67zZ9O4W2lL8I1WABJKBD
 a7/WbsKKDksdq/8389PAgdqanes7VQ8Ax5Lo2VEM8NgRXj4jcIBrl6f0v0pazgKS
 y95h4g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9gcjw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 21:46:51 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386df943355so4071953eec.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 13:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161610; x=1796766410; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+sPPf5ZmPR9YEI4vbeAzQ/A+pXkJC+qhYTpNh1Pq3bI=;
 b=Mdu1pqj4OH0xdRI33yQh1eaMNhzo6ffmXlucUtNh5C/4qf8RQcCCNO9JOoLgyI1vhb
 14qqd54Gex7l+4s/x8aydjXU/SlDmayD28agZxjyr4LLh8vihOuyr4fVeio0uzojiYJC
 ZX2VP+q99Thn/BJEvFzf23FKySYwwZHzdE+q5597Ejf/11MS+onYEHX/oR9yZZ+NmQSo
 FwKroJTbOmo2/lrM9Z0sJW7SwZLoHA2bTB58UZ/K/Z/Xflq+ZTeZkPkL6hT7Vo/Q6gBr
 Lg3WcKkqtTkBnoaszxduQNlv56G7KxJQMnOL84DX/5w/zfluy6HjkNc3QVLq/EywM2Hc
 Qw7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161610; x=1796766410;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+sPPf5ZmPR9YEI4vbeAzQ/A+pXkJC+qhYTpNh1Pq3bI=;
 b=y1y8beyxXesnVmn3IKZDJso1/CSB9IqLaHUyX5DPPI/Trv3w1KKGBtWUZc+WTo1rp4
 eCxhmPd0ELHdHi831IF7hayda7KSMB1HLPTlI+EY/iA0WFkU1SeQQ998nWMbosqNewQ2
 kVD/4lUaOofJppprHkHx2QBkfLcKKM6dOPTf+9JW+HkNmoR629rL5DcmYeIeitwPC1x9
 u9iZHxomSjHzkwW9U7NOSsZzZEJ8hDJs46tTvD4UcWh5VPGAzzJwA+sSf9Yva8gvg1vV
 jqqCQ1cVz89XVO7qToOCwhNoNCa1rmkVasNrFHkfLMo5/qigfB5RhfjqeCgfNCUPcyyk
 9x4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF0lFZ+TgWhxPA4FMqPEGAmZtZ900hTNCHKLS4RZ9GTj6AKkhtUi30sC7VPsmWekpduElvqj0MVyL1L@nongnu.org
X-Gm-Message-State: APuU4Z/z+ndAtul5xfuj+pqxs11vzCeVuVUf5zHCjqFg809KM6g01jYs
 Eiz/FVtKO9QWx0KNfrUsVj5o6mjKHwhrSjPZDi0KpL92AHoJbqVl5qIwhmQR6qy+gKQfZOd03CZ
 j/PCzPXDjbkHR4le2qQe6xIfuN4nQ+03XNNcKFbiW/+RTmhXxi+HTaM39Gg==
X-Gm-Gg: AZFdTZepyb4QAK8ZM0bXKVl1K9rEzg0BBdBaiT52ULnMxqmo3ltO70wgiuY9r0N+kEJ
 ChlK5aCktKYJHAHrF+SZhL28MviWFQjPoK5ZZh0eZykJNqy6EAN6zo1Hgy/XQ0crxh9HOZW38LL
 OHtDSw3+12nsnkf+r8ibE1rlR1F4iivu37qiuARHHhb95LktsE9Ia1SV8pDYk578DtGawVzL/a+
 l+GHICTUyhskd9vcP+y3ypnNTlMWVkJIAc9fgU9OsrjRuily2FUX1la4gwo+ulSpZB+k5UBV8R8
 EC6uxBK+TP/7Zhq7jyashxp1gn+vDDm2OK9jcBQhMcuxorkJrWwHpmW9VoYjHwYFGhLljJuvh3H
 +xSWNkZi1mDb0l0f8sHFavhRE3GC2jztDpQmW6nG8MwRCFY25s32tzRLooYwhz18uZQWmybuK+4
 q9/nsjNpNElAlw77f4kOxGDx5NpP/cthIxf5bWlI3CtA==
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id
 5a478bee46e88-3856f94ed95mr39416019eec.7.1796161610320; 
 Tue, 01 Dec 2026 13:46:50 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:385:5ea7:73f with SMTP id
 5a478bee46e88-3856f94ed95mr39415996eec.7.1796161609760; 
 Tue, 01 Dec 2026 13:46:49 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3866f299d0bsm98199775eec.19.2026.12.01.13.46.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 13:46:49 -0800 (PST)
Message-ID: <4059cce1-9bf6-4849-8327-6d4a8f3c2e11@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:46:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] meson.build: windows-arm64 build fix, use _setjmpex
 instead of (removed) __mingw_setjmp
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Stefan Weil <sw@weilnetz.de>, =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?=
 <marcandre.lureau@redhat.com>
References: <20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com>
 <48bf78bc-173c-4bb1-8230-50e465a0a95a@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <48bf78bc-173c-4bb1-8230-50e465a0a95a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 6IUzYwdSyHnfjJOZcyMZpRZFSxIWgKFs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfXymMVNs62Swlb
 p3LT75wYAgGtpG8Qdx+Vsvy/SBZog2F7WVfUWCZRT+gjIYyjgeS1gsYPSDee0giEcBwduIiDCju
 wV4wYnqu+qNUGOzw/kL0LrPu9GYGdKU=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0f404b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=ay9kNlXHPJgm7FqlSCkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 6IUzYwdSyHnfjJOZcyMZpRZFSxIWgKFs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX+2gpoDUaGdrF
 CjkAgUnXfO2fREzk1QZAxLMQWnS9aC/N8ECUHtJpuWwJRVcYyqkJoNKn4S7mFt87cOuphUIu8av
 s+JwIKOeOG9Esp3BbHq24XzhjsJKBWUcCKrtptT6ZiJfCw2S34zo3gKX45uL2RO8Y0DAchXdhlr
 9HjLWVjMOw7hr90gPJEUVvTCXnMjtgYR+xAG46N9Kc7MOnDHT56lnkVYzkwsY+vynj4uG6I3mbv
 ojBqAxL1ACbyfJR0JPz6Wq7xnnPRkN+6k7VVq6bVWlZH5O5aeG5Snub3iVTygvy5VVeye37iIXP
 wzGZxAjxgHHK078vm9acdp3mcWoDS0bHthgy6Yg7Tkhx9RShcDrznXRFavFDh4D89pKi8HrZ6oq
 6SorTtlodOzBtY7KeekKEYPT2wE3wJpyhYW5BrwEZzOmPFiO+a1Mcpud13jyEohmdBUdZgBE/D8
 lAnD8KEYCW/nOQ6b4xQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010086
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/2026 10:56 AM, Philippe Mathieu-Daudé wrote:
> On 30/11/26 23:11, Pierrick Bouvier wrote:
>> mingw-w64 removed __mingw_setjmp for aarch64, as its usage was
>> replaced by _setjmpex, which has the same functionality:
>> https://github.com/mingw-w64/mingw-w64/
>> commit/326b51ef75c4dde099edb063a573b7d114a93af1
>>
>> This change reached MSYS2 with toolchain update a few days ago,
>> mingw-w64-clang-aarch64-crt14.0.0.r757.g7dceb7d77, and configure now
>> fails on windows-arm64:
>>
>>    ld.lld: error: undefined symbol: __mingw_setjmp
>>    ../meson.build:3226:4: ERROR: Problem encountered: mingw must provide
>>    setjmp/longjmp for windows-arm64
>>
>> _setjmpex is provided by the Windows CRT, so this works with
>> both older and newer mingw-w64 versions.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>   include/system/os-win32.h | 14 ++++++++------
>>   meson.build               |  6 +++---
>>   2 files changed, 11 insertions(+), 9 deletions(-)
>>
>> diff --git a/include/system/os-win32.h b/include/system/os-win32.h
>> index 22d72babdf4..f3896763cdd 100644
>> --- a/include/system/os-win32.h
>> +++ b/include/system/os-win32.h
>> @@ -56,19 +56,21 @@ extern "C" {
>>   /*
>>    * On windows-arm64, setjmp is available in only one variant, and
>> longjmp always
>>    * does stack unwinding. This crash with generated code.
>> - * Thus, we use another implementation of setjmp (not windows one),
>> coming from
>> + * Thus, we use another implementation of longjmp (not windows one),
>> coming from
>>    * mingw, which never performs stack unwinding.
>> + *
>> + * mingw used to provide __mingw_setjmp, but it was removed in favor of
>> + * _setjmpex(env, NULL):
>> + * https://github.com/mingw-w64/mingw-w64/
>> commit/326b51ef75c4dde099edb063a573b7d114a93af1
>>    */
>>   #undef setjmp
>>   #undef longjmp
>>   /*
>> - * These functions are not declared in setjmp.h because __aarch64__
>> defines
>> - * setjmp to _setjmpex instead. However, they are still defined in
>> libmingwex.a,
>> - * which gets linked automatically.
>> + * __mingw_longjmp is not always declared in setjmp.h, but it is
>> defined in
>> + * libmingwex.a, which gets linked automatically.
>>    */
> 
> Do we need to add libmingwex.a to LDFLAGS?

No, it's included by default.

