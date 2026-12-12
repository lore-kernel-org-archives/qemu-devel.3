Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3915606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gzIOmGcd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T792k1bp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMX-00062D-47; Sat, 12 Dec 2026 10:50:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMU-00061L-6R
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:14 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMS-0004sA-34
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:13 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC59LT51831724
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=zQueQrLJ+yzYJtsiwgQB5k
 nwqVUq34Elm8ChbvknbHs=; b=gzIOmGcdhNC/SVh7HljBKY/gxBjSOSJgGp7ESC
 MjIo5xC29LA5F0GLy5jWe08u4rGdZWuwUrmnFfINUZUBuAjYNF0FIuT3MTIoXvao
 q/s4BsEFE9Jh69I1LyOuxEPA1+cu4Z97L7oFcAoKYaFfjyx6BG2lWSHU39Vvg8uI
 VyFkKXZOKA7cqs7/0t+wKSbqbDOnYoXy8TrvVea/5zTk3StoXq2yB1KP6CZl3jNo
 qKlu3/TtlkDhUgQlaxEfbuYOwZ1zjrhUF0bQQZDbsJUjYOuyRHj1WeGs/WiowbZC
 KQ1DX60R5yL2HH+6CRr2o0CeAFqVOT1mbaLPgDZ6mDxunWQQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd8yke-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:10 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-33713e5e6daso2360122eec.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090609; x=1797695409; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zQueQrLJ+yzYJtsiwgQB5knwqVUq34Elm8ChbvknbHs=;
 b=T792k1bpPqs6s94cEPEq7mNT77ANrwmY2+0JGXylBDpSsTYxiHcafssYCtEwqmKX0w
 SkeYj8p3nA6OdPGhIghIphifeoLNN+8lBcE1qUko4gEwTad3ca31GWn7V+nf/bOy7j1/
 h6c9PMDO2M77ThR5dqnRYks9c0tuwGMb0ZzwPDTmfSzYuDUMA77ume7PW1P5k5w3MHlO
 qwzyRSUaAKbVokgFXql6TRN/qhsByiJ0mftkfMWfhEPkBJeI+GLQZ+ya7AYVyVJWXm9k
 aKVCoAHxd1cS8rz5UyA7kSwLeveNXkRFBrStT0fflqJJmLumme9z4Yauyjlvaqie5xQc
 /uuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090609; x=1797695409;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zQueQrLJ+yzYJtsiwgQB5knwqVUq34Elm8ChbvknbHs=;
 b=1UtCVea4JQ0E1uf0yK9kZWeXgObqnoY8CucFGuiHa6rKFhASPstpLepwVwelXkyiOm
 xfoUahmKh65GTP0IErbz/FiXoVl0FXhyb3wdVvSP2pGy3V+99afJIKbF4agij8Ol0xB4
 2VMmos6W9kcTQ+C4snVHX7I0gKJFesvYNTLzn14DAE3N3UhzbrJ3S3HnqfRnGdjNM9gb
 JqtEWiPXYBo/ZioBVL9XH89weseEv66QAktG1KOjK9b/rFRRmiWy0hu/+xcWDCMTVIoT
 I1c2rCZlXxNg6fE5IvmG+H6OK/uKw9P6uQZIrbmINXUXAi0hrK4LfLqUuMdWd64XDPDo
 cpvg==
X-Gm-Message-State: AB4q+uHiSx4R8u20tI0qHLaI+drrVCkwRiMcnIh6sBEqRH9F6MU9DtGq
 CvzqvTaDxLXurG3xuTf8WPcwzThaqv1oq96NvIOe3kvrxsx4aZj7gAZbxHyLYtpdG7U+jndJhLu
 5PH0PwkVV6LF7Z4PQlznbyu6ivzO5lfRYoMGaJh1JMfFD0OxPKO7s8EWDgq33GLy6iA==
X-Gm-Gg: AZFdTZde1qhP1hDWQNNB7EVeaFMFxNDQh2ARTA6KQkYsNzxanV569y1D/fp6iBPjjFa
 7hVLhJe+rDD4Xaqv0mB8pPcj6111rb7S3mhISaLb2JCDm/ajiZK9bp+76pMysVs2Aw0cGlm6qH+
 NPaSjb4vRvBk0gSLMcijkeP5H4hsLC/VzxKOkYJ5YkkppTKQ9qaRjY94Cqox0hDISRF++OTfD/V
 6Y9brGV9vWfO2rX8FovKBwQoeSWgbhgsiM5ESuWORNswNILTejwVx1Eiu0vuOcPvfDJnbuT1SoU
 xieGcU1EktpgtZn/YTDYies8bqT81FZ+Ck+Q8N96qsxteHchMZFMYz6yA8rw+Ix8k+bpYEELwd9
 8WhwbHE2EVqIMzO/fGukVYVU7S5rY/5mWBOIcIji9a06A5sAfhS6UYg6QbduQk1poKugeNQmGfR
 f87WXu6u6RRUxT/kMbcYv1
X-Received: by 2002:a05:7300:e2c7:b0:387:3248:15b9 with SMTP id
 5a478bee46e88-389f643f534mr2281166eec.36.1797090608981; 
 Sat, 12 Dec 2026 07:50:08 -0800 (PST)
X-Received: by 2002:a05:7300:e2c7:b0:387:3248:15b9 with SMTP id
 5a478bee46e88-389f643f534mr2281146eec.36.1797090608437; 
 Sat, 12 Dec 2026 07:50:08 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:07 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH 00/11] hexagon: qfloat fixes
Date: Sat, 12 Dec 2026 07:49:55 -0800
Message-Id: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfXxeQvgRom241Z
 gYa6qzq+WgAxGFHBniq6bCIymZA416DoUynCrGUmKYVrJSxRW3yny70It/fMvKm4ij+3nquSx6w
 xnEbzexEQlpYhEFSEuVAZn/AX3PZzrJBWEPLiej8BNS90/zquuLlN5sDe81rtXIEzHaC7Ox/zq0
 DMJs16NSwttfVm0R8EDia0PdBimyGwU8JAtWF+H4LfQN2KZXgk6RPMywc5JslgICWQpW1zulU7J
 T1OsoEPAJK4DCuBDBRmbmOMZOhg3JbqH/Aq0D5T5ChH9YhXjQEdOKFXogjCOdzDNzMOFkD6yvlU
 F7ReAfgyQVjuBwQDxUD6NQEw8ZWsorI2qtwF/oq5Y9r2PnscUD1OSwGgxxAtTD27p3ceTcH6UaL
 iPLOQEpM7x6t5VCVJ0ePOgzOLmeOSIYOwr2jlM/W2aUDrjjz3bJVmesTujnJoOkCgMuRDXcvcmn
 czmyKg3H5MgNesK8ECA==
X-Proofpoint-ORIG-GUID: NgQWTnJadUPpBTF1z5bjrQJn8Al3uJdg
X-Proofpoint-GUID: NgQWTnJadUPpBTF1z5bjrQJn8Al3uJdg
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1d6d32 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=_7zfXbvB9AE0gZvWHRwA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX8LpBhYWSeZpU
 8VRU8mp/9T9PSYfyUt61ef2wzEZpqM7tyzpF+XL/fBttIwAHPDWARDbc+d0XKoRV5TAv4v6A2gm
 1ZvyAW+zD1ehnqEeusi1gOL7QqGA29Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120062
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2hlbiBydW5uaW5nIG1vcmUgY29tcHJlaGVuc2l2ZSB0ZXN0cywgc29tZSBIVlggUUZsb2F0IGlz
c3VlcyB3ZXJlCmRpc2NvdmVyZWQuICBUaGUgaW1wbGVtZW50YXRpb24gb2YgUUZsb2F0IGhhcyB2
ZXJ5IHNpZ25pZmljYW50IHBlcgpEU1AtYXJjaC1yZXZpc2lvbiBiZWhhdmlvciBjaGFuZ2VzIHdo
aWNoIHdlcmUgb3Zlcmxvb2tlZCB3aGVuIHRlc3RpbmcgYWdhaW5zdApvbmx5IHRoZSBuZXdlc3Qg
RFNQIGFyY2hpdGVjdHVyZSByZXZpc2lvbi4KCkJyaWFuIENhaW4gKDExKToKICB0YXJnZXQvaGV4
YWdvbjogZml4IHRoZSBwcmUtdjc5IFFGbG9hdCBvcHMKICB0YXJnZXQvaGV4YWdvbjogZml4IHRo
ZSB6ZXJvIG9mIHY3OSsgUUZsb2F0IG9wcwogIHRhcmdldC9oZXhhZ29uOiBmaXggdGhlIHJvdW5k
aW5nIG9mIG5lZ2F0aXZlIHY3OSsgUUZsb2F0IHJlc3VsdHMKICB0YXJnZXQvaGV4YWdvbjogZml4
IHRoZSBleHBvbmVudCBvZiBhIG5lZ2F0aXZlIHBvd2VyIG9mIHR3byBpbiBRRmxvYXQKICB0YXJn
ZXQvaGV4YWdvbjogZml4IFFGbG9hdCBvdmVyZmxvdyBhdCB0aGUgbGFyZ2VzdCBleHBvbmVudAog
IHRhcmdldC9oZXhhZ29uOiBmaXggdGhlIFFGbG9hdCB0byBzdWJub3JtYWwgSUVFRSByb3VuZGlu
ZwogIHRlc3RzL3RjZy9oZXhhZ29uOiBhZGQgYSBRRmxvYXQgc3dlZXAgYW5kIGFuIGhmIHJvdW5k
IHRyaXAgdGVzdAogIHRhcmdldC9oZXhhZ29uOiBwYXNzIGh2eF9mcF9zdGF0dXMgdG8gSFZYIGlu
dC10by1oZiBjb252ZXJzaW9ucwogIHRlc3RzL3RjZy9oZXhhZ29uOiBmaXggdGhlIHFmMzIgdGVz
dCBvZiBxZmxvYXRfdjgxIHdpdGggc29tZSBjb21waWxlcnMKICB0YXJnZXQvaGV4YWdvbjogZml4
IHZpbG9nMiBvZiBhIG5lZ2F0aXZlIHFmMTYgTmFOIG9yIEluZgogIHRhcmdldC9oZXhhZ29uOiBm
aXggdm1heCBhbmQgdm1pbiBvZiBOYU5zCgogdGFyZ2V0L2hleGFnb24vbW12ZWMvbWFjcm9zLmgg
ICAgICAgICAgfCAgMTYgKy0KIHRhcmdldC9oZXhhZ29uL21tdmVjL21tdmVjX3FmbG9hdC5oICAg
IHwgIDExICsKIHRhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9pZWVlX2ZwLmMgICAgIHwgIDM5ICst
CiB0YXJnZXQvaGV4YWdvbi9tbXZlYy9odnhfcWZsb2F0LmMgICAgICB8IDQ5OSArKysrKysrKysr
KysrKysrKystLS0tLS0tCiB0ZXN0cy90Y2cvaGV4YWdvbi9mcF9odnhfY3Z0LmMgICAgICAgICB8
ICA0NyArKysKIHRlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF9leHQuYyAgICAgICAgIHwgMjYxICsr
KysrKysrKysrKysKIHRlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF9sZWdhY3kuYyAgICAgIHwgMzAx
ICsrKysrKysrKysrKysrKwogdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4MS5jICAgICAgICAg
fCA0MzIgKysrKysrKysrKysrKysrKysrKystCiB0YXJnZXQvaGV4YWdvbi9pbXBvcnRlZC9tbXZl
Yy9leHQuaWRlZiB8ICAyMCArLQogdGVzdHMvdGNnL2hleGFnb24vbWVzb24uYnVpbGQgICAgICAg
ICAgfCAgMTQgKwogMTAgZmlsZXMgY2hhbmdlZCwgMTQ2NCBpbnNlcnRpb25zKCspLCAxNzYgZGVs
ZXRpb25zKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X2V4
dC5jCiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X2xlZ2FjeS5j
CgotLSAKMi4zNC4xCgo=

