Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE8B606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HBwNXhh0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6BtOObl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sH-0002jL-SL; Wed, 16 Dec 2026 21:05:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s5-0002eK-SS
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:30 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s3-000806-OL
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:29 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuVSD2547111
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 3g+v2qjKmzEybZaFyc5tR0HjEO20COrkN0Xm4um2vbc=; b=HBwNXhh0YjXsd/Z6
 67+7kIAFtO8qGi54KwmzYHHfC36J1EnkeJB8ON1B6+2nUdWkjFSTnNld1+hQyG83
 rXen9KSQA1LL+LPhZBt7VlocqCTQd8zUU8gt+11VT1SUOTfkoBeWZYUTajZAKiTR
 ktpRwTLnRlM+KMl55g03cytgJyuVtBTUV8l0A2vxk+GidgpdodFlvmZhKeEZoVpH
 99xHIaTLLWBp9BfOJVqwJrjYnRk83WsmBuKZ1JpPE4/awn8MiIqQmWF6qkLYXvK/
 deT+sYNwtbnelKmxJOCjgcqk9s3AklPINOG3LhDlef9CD8rBzOPWbp5rDcvaXhH7
 Ey+Y5g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9jpb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:26 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a3b2cd6aaso489100eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473126; x=1798077926; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3g+v2qjKmzEybZaFyc5tR0HjEO20COrkN0Xm4um2vbc=;
 b=W6BtOOblgtgtgPFDP9Z5t5zc+rOOI7Itb+6xK9Jsce8Ke5S+xU7XI1+FjDHtpGdAEk
 i9rpOA55xmlYjy8bhtRnS+3KTevCUmqjPlU0862rchK5LSpWxiCq/B5H5ilcO5S6R7HS
 91DHYdLMTGFMEkHU2o6ki1CWXeVvsJyULK5zfzxhk9jggVXIQBL3vSeGFRmXJ1YpQzQ+
 +so9fVA2ObeXBzdeZ9ffPyG/LROfPMdFFU2BO2e7ltnGC6dLLNgTwCeP2X7f2nSGIrbZ
 X6CbejBI2Bgnkd1h3qvYqRuw4Ubcv8gplpfKsJGxuu48FE2+zsPQuhUhZCwMnAJ48Tof
 fXyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473126; x=1798077926;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3g+v2qjKmzEybZaFyc5tR0HjEO20COrkN0Xm4um2vbc=;
 b=E4ze6+4fE/pgnVMjQmh2VYd7T++OqSlsQK39Q1ezxQ0Xbw7IX8incy/P674FRn4d9C
 7p4yBz/A5HnmpmYd92Xjvvqwog5c7UsbuBWLZFI6rxnvl5pf1jQuUCS1TZ9pSNJgxDM8
 6MFkLik0tNZDpvukmkDPr5ZRwtPAFnfsJyYxXB30jqw1SnqVwMMD8vqtJp+RUAhWN/EN
 7zuXQWrQ+E1ejqKN9jxqm2JA05Jl0VDsAil16ZJwCi4o9aas9dFOP/utiKTKGwq3DbVi
 AGlUb/0iXKra2v0FEmxfHRRQ4R/VaK+Ves0+U2gQyySEHhZak9TMr0+Eg28eGLI0KLxK
 1vLQ==
X-Gm-Message-State: AB4q+uEoYA3RhiVHPz165DCe2vU+q4/kZutux+gVZ48Xha2w1h4/Xzy2
 g3LttU47UHgubedE2svSRJdkxkGxMOK9CXAXaaXblEHzbaID7LMkfttQoyixAWrxDAXPJ5bCQ3V
 kSdnC+42DeqZMivsBG2CZ+Nx+odQBg95biGktZU6t4+ygWHXawhCLDrSw5X6hcKlsVA==
X-Gm-Gg: AZFdTZdBDsW3meT5nyyd+L+sWP1bjHz7tQ+HHWrJgHu/dp24F+hCjkwGZI+F/FkXTqS
 fCGxlXan1NiLhvh6bx6C+61vH9S5ROVqVPxNV6eFN7aHjCobkBUplCwadW280UsvnPetQbSWA3E
 O0ko2UuC6Kxkylp1KdsUe3AOuUF+0F9zqab1NQO00R/Z+x5XrCXnp8oWQLZs6ieRgmL9YeuLOHm
 8CeMrPjy7Riv7x/IB3naZ+tgFB2jL5gKQCUDkmu9cTpDlzbUXffMWPu/PwHuX3t69ESllc5jKU3
 gIB0q6oeRWHt36Bd6+j0X4mh75kVFF95nWSxcPwmqNR0AxZ4ry/ardKrseu7Il9slO6Nl9CMZBS
 MCaT9DfftgZby8DA+11MlU79wqCRHRZpUd8W8DwI+W+hTYVCig0NjW663K8HkGPQvTsaCOHIQ7T
 gud1BkBPGYDogwHjTyj2bsF2dJXILFQhzD
X-Received: by 2002:a05:7300:6da2:b0:387:4ea2:b362 with SMTP id
 5a478bee46e88-38a72664741mr257586eec.30.1797473125485; 
 Wed, 16 Dec 2026 18:05:25 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:4ea2:b362 with SMTP id
 5a478bee46e88-38a72664741mr257550eec.30.1797473124909; 
 Wed, 16 Dec 2026 18:05:24 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:23 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 07/35] tests/tcg/hexagon: add a QFloat sweep and an hf round
 trip test
Date: Wed, 16 Dec 2026 18:04:35 -0800
Message-Id: <20261217020503.579134-8-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: -xpWepSSG17rQjuxop4GStb61oLA2Ub1
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b234366 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=J1dbXRmjabeSyA1P:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=DZl_OWrFaZK2uUVVHmkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX9/SSWPsj6Ohz
 OngUr4JJYrdGfeM4rfpp3NTZyzfGJo7ZcNkrVlQBTKr5qXjO2ljCuPtJORL5Vp+f1kiYn+YGh4z
 uXVw7Xm9/Owy7RShYu22Q0ob7VKHeZ8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfXz/WXO4PcN9WO
 FxIVdqgbvs9+cxkZ4HTuh8H4cvpxrvEnr/PmUrfx7JQ5enDYEgESnjIh13+eu2r3cjuHcbEamZe
 MxiK54zJzC8EBA6P4EqBiIHO1GML2FZULWW2EXvkKctiuhnYYxG5dxxP1c3qoywF/3o135U2Ml6
 VQBZnsvLnHmYoVMkwNttjD9WvyqorssFZignbsghYOUZ/8siqmIi5gJSt6Kw+6rG/MUyl4hFR/y
 OO/TBE7QepFLkBEI2VHcfU16+GiYDfQA9u4ntvCBwmOVa0wxvHG0IMeQUWzPOXTWAnR7b5WSQpv
 4VHvhDTsdVjDn3LEO+/AFWe7g+aRpE0mtOMvPnOdWVVE8ysGbcVInp8WEQmNLJ2eUkqMBPFBeH8
 2Qowb8tQuHOTzndFhN5fujGkMmSEgV+Iv8vpJOi5aoqVRav0f7PPZr+qx+ZIHANjepZRC3UH/VO
 vI+O+N6w94/nfx2l+hQ==
X-Proofpoint-ORIG-GUID: -xpWepSSG17rQjuxop4GStb61oLA2Ub1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170007
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGFzaCB0aGUgcmVzdWx0cyBvZiByYW5kb20gb3BlcmFuZHMgYW5kIGNoYWlucyBvZiBvcHMgaW4g
cWZsb2F0X2V4dCwgYW5kCmNoZWNrIHRoYXQgcWYxNiBhbmQgaGYgY29udmVydCBiYWNrIGFuZCBm
b3J0aCBpbiBxZmxvYXRfdjgxLgoKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJy
aWNrLmJvdXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8
YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRlc3RzL3RjZy9oZXhhZ29uL3FmbG9h
dF9leHQuYyB8IDg0ICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0KIHRlc3RzL3Rj
Zy9oZXhhZ29uL3FmbG9hdF92ODEuYyB8IDQ0ICsrKysrKysrKysrKysrKysrKwogMiBmaWxlcyBj
aGFuZ2VkLCAxMjUgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90
ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfZXh0LmMgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRf
ZXh0LmMKaW5kZXggOGI3YWY3YzNhNmMuLjNkNTdiMDkwMWQ2IDEwMDY0NAotLS0gYS90ZXN0cy90
Y2cvaGV4YWdvbi9xZmxvYXRfZXh0LmMKKysrIGIvdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X2V4
dC5jCkBAIC0yLDkgKzIsMTEgQEAKICAqIFJlc3VsdHMgb2YgdGhlIFFGbG9hdCBhcml0aG1ldGlj
IG9mIHY3OSBhbmQgbGF0ZXIsIHdob3NlIHFmMzIgYW5kIHFmMTYKICAqIHZhbHVlcyBjYXJyeSBl
eHRlbnNpb24gYml0cyB0aGF0IG1ha2UgdGhlaXIgcm91bmRpbmcgZXhhY3QuCiAgKgotICogVGhl
IGNhc2VzIGNoZWNrIHRoZSBzaWduIG9mIGEgemVybywgdGhlIGV4cG9uZW50IG9mIGEgemVybywg
dGhlIHJvdW5kaW5nCi0gKiBvZiBhbiBleGFjdCBuZWdhdGl2ZSByZXN1bHQgYW5kIHRoZSByb3Vu
ZGluZyBvZiBhIGRlbm9ybWFsIElFRUUgcmVzdWx0LiAgVGhlCi0gKiB0ZXN0IG11c3QgYmUgcnVu
IG9uIGEgdjc5IG9yIGxhdGVyIENQVTogdGhlIHJlc3VsdHMgb2YgdGhlIGVhcmxpZXIgb25lcwor
ICogVGhlIGV4cGxpY2l0IGNhc2VzIGNoZWNrIHRoZSBzaWduIG9mIGEgemVybywgdGhlIGV4cG9u
ZW50IG9mIGEgemVybywgdGhlCisgKiByb3VuZGluZyBvZiBhbiBleGFjdCBuZWdhdGl2ZSByZXN1
bHQsIGEgc2lnbmlmaWNhbmQgb2YgLTIgYW5kIHRoZSByb3VuZGluZworICogb2YgYSBkZW5vcm1h
bCBJRUVFIHJlc3VsdC4gIFRoZSBzd2VlcCBjb3ZlcnMgdGhlIHNhbWUgYXJlYXMgd2l0aCByYW5k
b20KKyAqIG9wZXJhbmRzLCBhbmQgY2hhaW5zIG9mIG9wcyB0aGF0IHVzZSB0aGUgZXh0ZW5zaW9u
IGJpdHMgb2YgZWFybGllciByZXN1bHRzLgorICogVGhlIHRlc3QgbXVzdCBiZSBydW4gb24gYSB2
Nzkgb3IgbGF0ZXIgQ1BVOiB0aGUgcmVzdWx0cyBvZiB0aGUgZWFybGllciBvbmVzCiAgKiBkaWZm
ZXIuCiAgKgogICogQ29weXJpZ2h0IChjKSBRdWFsY29tbSBUZWNobm9sb2dpZXMsIEluYy4gYW5k
L29yIGl0cyBzdWJzaWRpYXJpZXMuCkBAIC0xNTQsNiArMTU2LDgwIEBAIHN0YXRpYyBjb25zdCBz
dHJ1Y3QgewogICAgIHsgMSwgMHg4MDAwLCAweDAwMDAsIDB4ODAwMCB9LAogfTsKIAorc3RhdGlj
IHVpbnQ2NF90IHJuZyA9IDB4OWUzNzc5Yjk3ZjRhN2MxNVVMTDsKKworc3RhdGljIHVpbnQzMl90
IHJuZCh2b2lkKQoreworICAgIHJuZyBePSBybmcgPDwgMTM7CisgICAgcm5nIF49IHJuZyA+PiA3
OworICAgIHJuZyBePSBybmcgPDwgMTc7CisgICAgcmV0dXJuIHJuZyA+PiAxNjsKK30KKworLyog
WmVyb3MsIGRlbm9ybWFscywgYW5kIHZhbHVlcyBvZiBhIGZldyBiaW5hZGVzIGFyb3VuZCAxICov
CitzdGF0aWMgdWludDMyX3QgcmFuZF9zZih2b2lkKQoreworICAgIHVpbnQzMl90IGtpbmQgPSBy
bmQoKSAlIDg7CisgICAgdWludDMyX3Qgc2lnbiA9IChybmQoKSAmIDEpIDw8IDMxOworICAgIHVp
bnQzMl90IGZyYWMgPSAocm5kKCkgJiAxKSA/IDAgOiBybmQoKSAmIDB4N2ZmZmZmOworCisgICAg
aWYgKGtpbmQgPT0gMCkgeworICAgICAgICByZXR1cm4gc2lnbjsKKyAgICB9CisgICAgaWYgKGtp
bmQgPT0gMSkgeworICAgICAgICByZXR1cm4gc2lnbiB8IChybmQoKSAmIDB4N2ZmZmZmKTsKKyAg
ICB9CisgICAgcmV0dXJuIHNpZ24gfCAoKDEyNCArIHJuZCgpICUgOCkgPDwgMjMpIHwgZnJhYzsK
K30KKworc3RhdGljIHVpbnQxNl90IHJhbmRfaGYodm9pZCkKK3sKKyAgICB1aW50MzJfdCBraW5k
ID0gcm5kKCkgJSA4OworICAgIHVpbnQxNl90IHNpZ24gPSAocm5kKCkgJiAxKSA8PCAxNTsKKyAg
ICB1aW50MTZfdCBmcmFjID0gKHJuZCgpICYgMSkgPyAwIDogcm5kKCkgJiAweDNmZjsKKworICAg
IGlmIChraW5kID09IDApIHsKKyAgICAgICAgcmV0dXJuIHNpZ247CisgICAgfQorICAgIGlmIChr
aW5kID09IDEpIHsKKyAgICAgICAgcmV0dXJuIHNpZ24gfCAocm5kKCkgJiAweDNmZik7CisgICAg
fQorICAgIHJldHVybiBzaWduIHwgKCgxMiArIHJuZCgpICUgOCkgPDwgMTApIHwgZnJhYzsKK30K
Kworc3RhdGljIHVpbnQ2NF90IGZudih1aW50NjRfdCBoLCB1aW50MzJfdCB3KQoreworICAgIHJl
dHVybiAoaCBeIHcpICogMHgxMDAwMDAwMDFiM1VMTDsKK30KKworc3RhdGljIHVpbnQ2NF90IHN3
ZWVwX3NmKHZvaWQpCit7CisgICAgdWludDY0X3QgaCA9IDB4Y2JmMjljZTQ4NDIyMjMyNVVMTDsK
KworICAgIGZvciAoaW50IGkgPSAwOyBpIDwgMTUwMDsgaSsrKSB7CisgICAgICAgIHVpbnQzMl90
IGEgPSByYW5kX3NmKCksIGIgPSByYW5kX3NmKCk7CisKKyAgICAgICAgZm9yIChpbnQgb3AgPSBB
REQ7IG9wIDw9IE1QWV9ORUc7IG9wKyspIHsKKyAgICAgICAgICAgIGggPSBmbnYoaCwgc2Zfb3Ao
b3AsIGEsIGIpKTsKKyAgICAgICAgfQorICAgIH0KKyAgICByZXR1cm4gaDsKK30KKworc3RhdGlj
IHVpbnQ2NF90IHN3ZWVwX2hmKHZvaWQpCit7CisgICAgdWludDY0X3QgaCA9IDB4Y2JmMjljZTQ4
NDIyMjMyNVVMTDsKKworICAgIGZvciAoaW50IGkgPSAwOyBpIDwgMTUwMDsgaSsrKSB7CisgICAg
ICAgIHVpbnQxNl90IGEgPSByYW5kX2hmKCksIGIgPSByYW5kX2hmKCk7CisKKyAgICAgICAgZm9y
IChpbnQgb3AgPSBBREQ7IG9wIDw9IE1QWV9ORUc7IG9wKyspIHsKKyAgICAgICAgICAgIGggPSBm
bnYoaCwgaGZfb3Aob3AsIGEsIGIpKTsKKyAgICAgICAgfQorICAgIH0KKyAgICByZXR1cm4gaDsK
K30KKwogaW50IG1haW4odm9pZCkKIHsKICAgICAvKiBUaGUgZXh0ZW5zaW9uIGJpdHMgb2YgdGhl
IFFGbG9hdCBhcmUgdGhvc2Ugb2Ygdjc5IGFuZCBsYXRlci4gKi8KQEAgLTE3Nyw2ICsyNTMsOCBA
QCBpbnQgbWFpbih2b2lkKQogICAgICAgICB9CiAgICAgICAgIGNoZWNrMTYoZ290LCBoZl9jYXNl
c1tpXS5leHBlY3QpOwogICAgIH0KKyAgICBjaGVjazY0KHN3ZWVwX3NmKCksIDB4MDE2N2I1ZGU3
MGQ0ZWI0ZFVMTCk7CisgICAgY2hlY2s2NChzd2VlcF9oZigpLCAweGJmM2IyODNhZDNiZDcxNTVV
TEwpOwogCiAgICAgcHV0cyhlcnIgPyAiRkFJTCIgOiAiUEFTUyIpOwogICAgIHJldHVybiBlcnIg
PyAxIDogMDsKZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYyBiL3Rl
c3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwppbmRleCAwMTNkODU4YTIwOC4uMWIyMjM5NDI4
YjYgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYworKysgYi90ZXN0
cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTQ3OCw2ICs0NzgsNDkgQEAgc3RhdGljIHZv
aWQgdGVzdF9xZjMyX3RvX3NmX3N1Ym5vcm1hbCh2b2lkKQogICAgIH0KIH0KIAorLyoKKyAqIENv
bnZlcnRpbmcgYW4gaGYgdmFsdWUgdGhhdCBoYXMgZmV3IHNpZ25pZmljYW50IGJpdHMgdG8gcWYx
NiBhbmQgYmFjayBtdXN0CisgKiBnaXZlIHRoZSBzYW1lIHZhbHVlLCB3aGljaCBjaGVja3MgdGhl
IGV4dGVuc2lvbiBiaXRzIGFzIHdlbGwuCisgKi8KK3N0YXRpYyB1aW50MTZfdCBzbWFsbF9oZihp
bnQgY29kZSkKK3sKKyAgICBpbnQgZSA9IChjb2RlID4+IDMpICYgMHhmOworICAgIGludCBmcmFj
ID0gY29kZSAmIDc7CisgICAgX0Zsb2F0MTYgaCA9IGUgPyBfX2J1aWx0aW5fc2NhbGJuKDggfCBm
cmFjLCBlIC0gMTApCisgICAgICAgICAgICAgICAgICAgOiBfX2J1aWx0aW5fc2NhbGJuKGZyYWMs
IC05KTsKKyAgICB1aW50MTZfdCBiaXRzOworCisgICAgaWYgKGNvZGUgJiAweDgwKSB7CisgICAg
ICAgIGggPSAtaDsKKyAgICB9CisgICAgbWVtY3B5KCZiaXRzLCAmaCwgc2l6ZW9mKGJpdHMpKTsK
KyAgICByZXR1cm4gYml0czsKK30KKworc3RhdGljIHZvaWQgdGVzdF9xZjE2X2hmX3JvdW5kX3Ry
aXAodm9pZCkKK3sKKyAgICBmb3IgKGludCBibGsgPSAwOyBibGsgPCAyOyBibGsrKykgeworICAg
ICAgICBNTVZlY3RvciBpbnB1dDsKKworICAgICAgICBmb3IgKGludCBpID0gMDsgaSA8IE1BWF9W
RUNfU0laRV9CWVRFUyAvIDI7IGkrKykgeworICAgICAgICAgICAgaW50IGNvZGUgPSBibGsgKiBN
QVhfVkVDX1NJWkVfQllURVMgLyAyICsgaTsKKworICAgICAgICAgICAgLyogMHg4MCB3b3VsZCBi
ZSBuZWdhdGl2ZSB6ZXJvICovCisgICAgICAgICAgICBpbnB1dC51aFtpXSA9IGNvZGUgPT0gMHg4
MCA/IDAgOiBzbWFsbF9oZihjb2RlKTsKKyAgICAgICAgICAgIGV4cGVjdFswXS51aFtpXSA9IGlu
cHV0LnVoW2ldOworICAgICAgICB9CisgICAgICAgIGFzbSB2b2xhdGlsZSgKKyAgICAgICAgICAg
ICJ2MiA9IHZtZW11KCVbaW5dKVxuIgorICAgICAgICAgICAgInYwLnFmMTYgPSB2Mi5oZlxuIgor
ICAgICAgICAgICAgInYxLmhmID0gdjAucWYxNlxuIgorICAgICAgICAgICAgInZtZW11KCVbb3V0
XSkgPSB2MVxuIgorICAgICAgICAgICAgOgorICAgICAgICAgICAgOiBbaW5dICJyIigmaW5wdXQp
LCBbb3V0XSAiciIoJm91dHB1dFswXSkKKyAgICAgICAgICAgIDogInYwIiwgInYxIiwgInYyIiwg
Im1lbW9yeSIpOworICAgICAgICBjaGVja19vdXRwdXRfdWgoX19MSU5FX18sIDEpOworICAgIH0K
K30KKwogaW50IG1haW4oKQogewogICAgIHRlc3RfcWYxNigpOwpAQCAtNDg3LDYgKzUzMCw3IEBA
IGludCBtYWluKCkKICAgICB0ZXN0X3FmX3plcm9fbmVnYXRpdmUoKTsKICAgICB0ZXN0X3FmX2Vu
Y29kaW5nKCk7CiAgICAgdGVzdF9xZjMyX3RvX3NmX3N1Ym5vcm1hbCgpOworICAgIHRlc3RfcWYx
Nl9oZl9yb3VuZF90cmlwKCk7CiAgICAgdGVzdF92Y29udl9xZjE2X2Y4KCk7CiAgICAgdGVzdF92
Y29udl9mOF9xZjE2KCk7CiAKLS0gCjIuMzQuMQoK

