Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51121606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIfhBZjH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R58v/YTb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY67O-0002MP-29; Mon, 30 Nov 2026 13:28:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67K-0002Lt-IZ
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:46 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY67I-0006Mg-Hg
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 13:28:46 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUHmQtq3389433
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UFvM8wszWti3/krgml/wxemLCmVAZfQsAH818uudZyE=; b=XIfhBZjHrEUuZ4cL
 s21XjzerEXSh4ZaEWugAwxwbFcfALxal46lBeguVrPSBYQsog6Fi+w54hDI7D+4d
 Z9iqho9T05eZB9qvmUpsjNQ6NgEBrlfVbHB7veUdtMhGtIQ09118Ybzw7q/kLioE
 boNf6AHCVVpMrHBkzzTYfLcsRWtitf+9E72KMGrU0+P0l5xnHr2FBfrWNUsqrg2y
 A3u54UMWO/8ZoqMt5gkLU3h+lez6hYEUceZ2M62QEHGpXSpRHTP9Czp+N+EhlwPT
 c633XgpDoCckM0KGctXmlttD+Ds8dySAh55rzS1onbGl+ngWFV9NLj717ZyepqGT
 lb2diA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndtet1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 18:28:42 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b55f4f3bb8so6614696c88.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 10:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796063322; x=1796668122; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UFvM8wszWti3/krgml/wxemLCmVAZfQsAH818uudZyE=;
 b=R58v/YTbtiJUcLvquc/2+PwLlZGsf9WleAhK2cQmXorrCyN6eJ7ubgqVVvIbYrF48S
 kgzx42VhiOxDKHa7GdS4PaYlvOMgVL14qfxLD4n5Rm3yiUujE3ihlbEJINnlFdF4N3Qh
 XlzhYKSPTc9UCgNrEcKj3JAo3pCSmgJD0eUq678n/XupkE/U00gDhmx9MjU9ux2xzdzc
 pw589K6/vDyYRXRdkMYLl+i1nZs1lMUP/ncVfb7twRvzsWqX71+wiHfS0burMr6k/ruq
 V5pFWoxMYKGIGms+fCBCmmfb0VwPFAzz1/Bjifmw5TeHPOLEqWUqpJdh+APKt2tZWHjk
 exgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063322; x=1796668122;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UFvM8wszWti3/krgml/wxemLCmVAZfQsAH818uudZyE=;
 b=JjGW8uX4c8AIcduesFmjr7KI7h1nMos5Xretj848ym9s29y6QlnWFLab1T+4YMNUi7
 53aCLsBqZxly/XlZw6r5QntTGlk0hw3z26vwf0Xgp8EIt3MUneQ8VbseWnj7cH9/vkbf
 zEoLAl/UUPuiJPYQrVfeWa2lENIThN17ge4/bjCKxiIydcCvOK9F3J95eQyi9vGMCOyb
 GBppBRR4AFyHbsxDvOJpM4VbLY66fM6d3qxTpwZXWiQJCvDBBNRu3vZhWRF+cD7t9E6u
 2lpvUimA4+Y7F9Yc10i0pf+O064b0HcVJmne9Rzok5ZCIIbs1NYQDmEae9HAvrTSauSd
 s5bw==
X-Gm-Message-State: APuU4Z8k3Ij85u6sa9IoCwHSiSKb2j7s6M052kDtrjvxCu/kCM3DvD47
 +2lHGZzisqrcY8FKM3PyPqeuA7ywWc9vZ1CzDK5hHJjTNcNkb4QGkhcYO6itfZcTEq794k1RrKZ
 O7NEeEU7IF2EkxgViwIEXfwXrUoCogp2iD8yMlRRNstNYcQrA3E+gz5NpjvQ0aqSzHQ==
X-Gm-Gg: AZFdTZcvIxIQ5NLvXLFB3jYOEDPoyv2P4LhhebPzwS/ho8Fa79johvNUOjL2zK2cAlo
 d0Iq3u4bOdpEwR5UgbQ1cRLjEwJDcpXLco2zjPpOhkF1EFzmjQYkagTBCxTtQKHEi0wXfQ97ihh
 p3BnlJwL9IbjBh2XpOmwNCcUSAViRBsshzVBWq9CDuj/TEZ7dzR3vEiHmFTtZwE9nINUyuGF2Sj
 NgKg1cTkHKysfH6YA0Q+H6rbOFPX5GHlMbiIYnZFj66C+jLyAU0E+11WHeLIbdPakeKqimlOQkQ
 p7mf5EJ6/oT3NWq4uz2Vtc7UDCIFaHKHsOXfMFYsFkncBlUopwZMh0d/jQlYH8kD8dcuTSgegfP
 ZtEnrDnczXIKn6Sb8HllH6xONYtKbl+/uVCQtxzvY6fYe6IoCWEiGtOx4UJY6nSW3sieJCBpN+t
 WA9DU+unN9MmvYl0TZdCm7
X-Received: by 2002:a05:701a:cc86:20b0:1b5:87b6:2906 with SMTP id
 a92af1059eb24-1b587b62983mr17174137c88.13.1796063321606; 
 Mon, 30 Nov 2026 10:28:41 -0800 (PST)
X-Received: by 2002:a05:701a:cc86:20b0:1b5:87b6:2906 with SMTP id
 a92af1059eb24-1b587b62983mr17174118c88.13.1796063321052; 
 Mon, 30 Nov 2026 10:28:41 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55684c85fsm121343818c88.14.2026.11.30.10.28.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 10:28:40 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 3/7] target/hexagon: fix get_exe_mode assertion in
 hexagon_stop_thread
Date: Mon, 30 Nov 2026 10:28:30 -0800
Message-Id: <20261130182834.3899244-4-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
References: <20261130182834.3899244-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dc05a cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=DyE358pAE-X188sEe20A:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-GUID: HVMENhRoMXbnnTUt-sdYl6A71Hkz_Oky
X-Proofpoint-ORIG-GUID: HVMENhRoMXbnnTUt-sdYl6A71Hkz_Oky
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfXzWe/ZE3lVUGN
 x2bq8omC/M5Cfyaq+9JnY3AiXD5ubitYMlJf+urifsSuFhRXJrwvgwzbt+27XBH/IRz6AuQJ9no
 zi08hqlUb44RZJUO3ZtwcyZLsBqsL4g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX3RUY+I6V9qCO
 gL7tYdfJUt8EclEkgroQqUgfdaBaHCvy/J3tP+TxyOxInmRMWN5Gq/Kefh4ZQb3WKanretDD7Q2
 8k/kXaRGLspDz18a27HOzUkKUess2I9nXeMHW2b9VEAkshoqNApxSfMLxg5rzhkQ1tUrrld5Szq
 LxcUYWDsUZMiJG+07K93kEGqigWW7QBlCXetMaOAfmgSXe+kEKcDxw2UoJ0e2VGT2C0VeZXdNWa
 7ujQHN7Q1sohG7PRnX3zmL0LymCbGMC2Q7nr+cW9u3OQCzF51Hpoy6xQaFfZ+4UCBYSRReV6IIq
 gQ74OeaFl4Wg0GfIes9kxVwNHva2mJEUmyk9jR+Sw2wdPvwTQHOATwnnjpeZUIZh3NeyvK+h/So
 zDzOJLElpSi7vgibm02b9NliFB7MnOiTpU4FhZiF1BI4St6i9gvuv6I24K/T6ycdhuJc6TA6f4E
 h41uxnRiiEFpULLR2kQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300073
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2hlbiBhIHRocmVhZCBpbiBXQUlUIG1vZGUgKFc9MSwgRT0xKSBleGVjdXRlcyBhIFNUT1AgaW5z
dHJ1Y3Rpb24sCmhleGFnb25fc3RvcF90aHJlYWQgbXVzdCBjbGVhciB0aGUgd2FpdC1tb2RlIGJp
dCBiZWZvcmUgY2xlYXJpbmcKdGhlIGVuYWJsZSBiaXQuICBXaXRob3V0IHRoaXMsIGNsZWFyX2Vu
YWJsZV9tYXNrIGNyZWF0ZXMgYSB0cmFuc2llbnQKKFc9MSwgRT0wKSBzdGF0ZSBpbiBNT0RFQ1RM
IHRoYXQgdHJpZ2dlcnMgZ19hc3NlcnRfbm90X3JlYWNoZWQoKSBpbgpnZXRfZXhlX21vZGUoKSB3
aGVuIGFub3RoZXIgdGhyZWFkIGl0ZXJhdGVzIGFsbCBDUFVzIHZpYQpoZXhfaW50ZXJydXB0X3Vw
ZGF0ZS4KClJldmlld2VkLWJ5OiBQaWVycmljayBCb3V2aWVyIDxwaWVycmljay5ib3V2aWVyQG9z
cy5xdWFsY29tbS5jb20+ClNpZ25lZC1vZmYtYnk6IEJyaWFuIENhaW4gPGJyaWFuLmNhaW5Ab3Nz
LnF1YWxjb21tLmNvbT4KLS0tCiB0YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMgfCAxICsKIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKQoKZGlmZiAtLWdpdCBhL3RhcmdldC9oZXhhZ29u
L2NwdV9oZWxwZXIuYyBiL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIuYwppbmRleCBmNTNkMzc3
YWIxNC4uNjgwZGNmNTY4MDMgMTAwNjQ0Ci0tLSBhL3RhcmdldC9oZXhhZ29uL2NwdV9oZWxwZXIu
YworKysgYi90YXJnZXQvaGV4YWdvbi9jcHVfaGVscGVyLmMKQEAgLTQ0MSw2ICs0NDEsNyBAQCB2
b2lkIGhleGFnb25fc3RvcF90aHJlYWQoQ1BVSGV4YWdvblN0YXRlICplbnYpCiAKICAgICBCUUxf
TE9DS19HVUFSRCgpOwogCisgICAgY2xlYXJfd2FpdF9tb2RlKGVudik7CiAgICAgdGhyZWFkX2Vu
YWJsZWRfbWFzayA9IGNsZWFyX2VuYWJsZV9tYXNrKGVudik7CiAgICAgY3MgPSBlbnZfY3B1KGVu
dik7CiAgICAgY3B1X2ludGVycnVwdChjcywgQ1BVX0lOVEVSUlVQVF9IQUxUKTsKLS0gCjIuMzQu
MQoK

