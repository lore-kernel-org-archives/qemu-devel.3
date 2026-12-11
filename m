Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5165A606A32E
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R8k+TG9C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XCe+KnAT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc6dC-0002rY-Lk; Fri, 11 Dec 2026 14:50:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc6d5-0002p6-SV
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:50:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc6d3-0000W2-Nb
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:50:07 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuLQA2579299
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:50:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 pU6OTNGn/0hiwReqC3WN9PQAwOXTw7Z7t2Pkez/YO20=; b=R8k+TG9CD7BGo6kZ
 RJSEVNLnsByF395t5eA1/99i0Tf9AiZXUYBHB+HTaz52u69OvWDtgXcrwmssWIa3
 luUCOMOcsi1StVoBSt3k+uM6Y6HYiv9nRck8Iu/MuBuDs1IkfITVXge5SUKipYrL
 ihF+AdisjcmAZICmqUk1Cv65qH4/rf3eta62okJ9CIHOgidnffNiET/Y/ZfOXK8H
 q8XPLvUcHftcczgJ6MxJCNg1rZhgZU2bjC8+cFbwg7AOzo3zPLsxBPETeuSS5dG0
 AhOFYXTVaBBd3M1O0qIYBxxfON267MMIsiEAp+yuCWU45EeFyD5QgmMLy5ftJwY5
 m8PW8Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukk0ft-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:50:04 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386c3309469so2007205eec.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 11:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797018603; x=1797623403; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pU6OTNGn/0hiwReqC3WN9PQAwOXTw7Z7t2Pkez/YO20=;
 b=XCe+KnATMQLrXxgpUbrlTXciMnordr/jSGOAOjRz5qlk21JvIqkP9AB9F3TkgKp+Ie
 Yx3SL9+tMWFBR8Z1OTCcXOqH5FpUfK5Mk5QxuugOaX1vbkorFtw0bZAt/NprTq4Cejph
 IMytkebNPdWpyYXoIllxdgpBWIFCxljBPdzuht2vAeLBl45x2Ojo0vHeVVRXb2I/gJXX
 5brruDRcD5H8K9wzsT9kcbN2jtP3fCs8HqZ7vSM1xaZVEbE8h8O46DWgZU9uRpAeRSKo
 n719ir29Qd4+SRtBFdfWyt3WrvMBFTtYu2SMA7GpGntzab71bYF7nREgI5bwfX4kjyE2
 vX2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797018603; x=1797623403;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pU6OTNGn/0hiwReqC3WN9PQAwOXTw7Z7t2Pkez/YO20=;
 b=dZahL7M3YS9MZZYeq9/uObYFpgZ0TV8ILdTwdGRCEM6lIpWzrRnBr8YNyaaz62kVNe
 oe8wIRxfJGfUAXsDM8xq4khav0wizYkuwakh8d/lTsC4V9OzwqEhzk5Z8pRHEuzFNr7A
 Q5tgtnF3fgdzhjQDYKTK8xP6pyorl4U+sPobaPlgRYJj/YLMggbqmcNaIIbgADS+EJ6g
 jO4U0oCA9Wp8MCjksjQuUvR57LomIy+fKPNc1qq9a7qTBiGyBkp1+LtJ51Ivj5umtz1+
 PLHQ1Yd57b1qTk0v/t8UD00WXK4BtenqtMwpKsc+qUiqCEFvAWwLMkg9/vCH2RcbS5pE
 Prnw==
X-Forwarded-Encrypted: i=1;
 AL+hErHTCyji7meU3hckK/SRdBl4i/ODCl0ss6RwwJRTncvDA1Zd+0aT2Mst4NFFhSbQdXHrPNz+www392Sg@nongnu.org
X-Gm-Message-State: APuU4Z9Z4UZQrij+0raI2HYILrOlY013FcVu9OpAY+ribBewDyCxoRzS
 YGZRPjcEFDq1e9gEuqUj/W9JgZ3py18XGJhlwwAI4jeD8RH7yiCuhgjJc14jtJ/wGv/hOXt45k1
 IwJqHYfGSXFsHcFVqmbxVC0PDomb8hlWeARxhicbzImL0mmysq9MpmQxuWQ==
X-Gm-Gg: AZFdTZd/LnAmdLh3b4TSA/RQPaKBwX1ypyLlcFAsqYxtoQwk/ZQl6aukLttLnK/l26q
 HOb7Om1ddLCAfwI6DiQt1HhFUtKHNhiD7KCNDzfdDj4LmkgZ+iW38QSANQQLLI+WHVzox8TsJk1
 EyVhwk5nWUp41QWL5NN5dqZB7i/fB5iz9MYcZCX1O0gSXYJBLp80tZYwhVR4cMZaD6ESGldkJv9
 fJl9JUnAXQfjzGXGbkJp/2Nk9y0B2jOKpxnAn5C5r2miERFrn/6CxwwD9Y70h2/fgMagYlHK+53
 n+1YXjiW6lW/lKtzjWuVcQGzB7Bw8S2MVWY4GtTJn4rJFSjCr+xRe8/iWpgZsmIhMIrCw4wKEX5
 xTlcZ7KkJbLCexhpHZ2/g2giKJrbjX0hWjeEgUVO9hhi9C5SB5c4LdMLDIQeiQAQOZAwPWIcy4p
 v5mu235qBHvb2mrtnIzPGn4JX6aapyOIexg7Wjgj5asZs=
X-Received: by 2002:a05:7300:2d07:b0:387:4034:c9b6 with SMTP id
 5a478bee46e88-389e3638e02mr3306883eec.28.1797018602805; 
 Fri, 11 Dec 2026 11:50:02 -0800 (PST)
X-Received: by 2002:a05:7300:2d07:b0:387:4034:c9b6 with SMTP id
 5a478bee46e88-389e3638e02mr3306856eec.28.1797018602216; 
 Fri, 11 Dec 2026 11:50:02 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f36e2ac1sm617629eec.1.2026.12.11.11.50.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 11:50:01 -0800 (PST)
Message-ID: <bbbc20fe-8281-4313-bd05-d13d43bc185f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:50:00 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/hexagon: report architecture name to gdbstub
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org
References: <20261211193314.3297648-1-pierrick.bouvier@oss.qualcomm.com>
 <e3d58346-eb09-4867-9276-e95351f11264@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <e3d58346-eb09-4867-9276-e95351f11264@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ax2sqGfw1R47lJIpK872FfskDl1w12OM
X-Proofpoint-ORIG-GUID: ax2sqGfw1R47lJIpK872FfskDl1w12OM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3OCBTYWx0ZWRfX6gAmkdi+IZxG
 dvUDkPWRzN2AthwGbPKPrJuuPietvoI2+Wguv+/HxchFHYCQx7E3d+JAPr7lVjFqCkwTlL/yp8J
 kpD/pIS1BpXXhYwsY2Db206XIdqRsZE7yx5H6wBazXbF2A1m4uJXGuL37VY+e1+wQz22jRuL7pd
 NfNm8D31qUASKDqZnZMR9bjbFt9xqvy+tFzxypASmLElzCmxr+DMYun7DxujHmB0sazUvlHV21B
 GzBO1UHInHoAodpuYFwQE7U9oVhhSsgII+2QIr4Sy0vMxnM56rxB4b/94zP1drdxUQmrR+nED07
 kzaZp0IgTHZ6ecqMR9yyC4L5Xa7aBEkVEwwJGY+LlbSfCUsduUu3xNwEIm+3ozGWkq1qg/N4jBq
 hydE6I3ZxFTn5ZuO0T3vLJ2gxfI7q3KLcA7csaH2SXUNjjP0Jhu9ghbnwkcvOYT0PRVTTKtgR06
 04RvZrmXHDcS67HYJlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3OCBTYWx0ZWRfX//cy/CrotDll
 0r9r1V8mdbCvS2Cb285dCqLhV2JYgAE2RmdAOJS8oO2SeDGqmFKR97jrTEe0D/s3ww2pX/T1GLR
 XdnCpW5DKIPoGcb+JwvfZqqfolDafxQ=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c53ec cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=ehYRL7wMAAAA:20 a=EUspDBNiAAAA:8 a=nUcJ-N0xqkrW5PaXfXgA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110078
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 11:35 AM, Brian Cain wrote:
> 
> On 12/11/2026 1:33 PM, Pierrick Bouvier wrote:
>> Without gdb_arch_name, target.xml contains no <architecture> element,
>> only xi:include of hexagon-core.xml, hexagon-hvx.xml and hexagon-sys.xml.
>>
>> LLDB only follows those includes when it already knows the target
>> architecture. When connecting with gdb-remote before any module is
>> loaded, it does not, so it never reads any register description and
>> fails with "the debug server did not describe any registers". Stops
>> are then reported as SIGTRAP with no pc, and breakpoints can't be
>> matched.
>>
>> Report "hexagon" as architecture name, so LLDB can use it as triple.
>>
>> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>   target/hexagon/cpu.c | 6 ++++++
>>   1 file changed, 6 insertions(+)
> 
> 
> Reviewed-by: Brian Cain <brian.cain@oss.qualcomm.com>

As a complement, found with this lldbinit:
https://github.com/p-b-o/qemu-linux-stack/blob/hexagon/lldbinit

which connects to gdbstub before having any target defined.

