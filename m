Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7462B606A31A
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CYRo7gsw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUS+Sq8W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYLTT-0001EI-2Z; Tue, 01 Dec 2026 05:52:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYLTF-0001D7-LD
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:26 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYLTC-0006WH-Gm
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 05:52:24 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1AQG2I827437
 for <qemu-devel@nongnu.org>; Tue, 1 Dec 2026 10:52:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 IVLKI+xOgmGlkvav+F/BdO9BhBkeoW3U7T4m66PJpVk=; b=CYRo7gswTC7cHEah
 KB5IYCAdnlj8wZ3Fjwn7mddJNmA3oZJ77JgaRGPG3JXCxyr1pyPQma9jBkrsl8xS
 y7jgXQbFpHIUekGf+bw/cvyNzwfksncvmjhLuyKSwJ1D5dMQWV531LHVX1Rawmb4
 RGeDgyBrjKkTJi6wDc5n6FyEvf++92q9CE4+dZkLBxD9eJ6P4PhB/fLCZ4q4A81X
 V23CjwX3Ek/VFUmc1RK8Zeb+9RWvdi+xCC98Fgu4D6Eak80QWRovg6IaFK9RXERQ
 1ayINc29LM72nt2KYoMY2oSnkMTuwhrNFxAjVeS5uMyp79+5EQQWeERnzxLltnfr
 /2Fi/A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1mwp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 10:52:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94961ed97d6so1910052085a.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 02:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796122339; x=1796727139; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IVLKI+xOgmGlkvav+F/BdO9BhBkeoW3U7T4m66PJpVk=;
 b=eUS+Sq8WOYWoM2f98tF4pncIjozeapv9Yh25rMz9wHyb/Dq+i0wB9SeUeQjy6/Jc9+
 NmJDnrH96DoE17zEvVwMkhzBtCdCxV3UQwmS6QoL9nbG5WW3cM2dGOwG1oqh6Ks/4+/w
 +Uyo+nY9SolwEdAfdZ+ZPtIUYuhbshl1bxQxwy5DVY4XCWkDoGTR15uHBpImMu14W9Qx
 RI6G6TTaFzVc+wDRUNoCGft3c6dPp33TxEj2x5UUcJkn7l0npCEvGnRvtITYHvdDMG3U
 vnAyGsromirux6Fh+GcS4wU4IGXsrlas8HAZtkEkYsCbVsDD9rVhUM4EAO5NWy4vDt/U
 cnbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122339; x=1796727139;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IVLKI+xOgmGlkvav+F/BdO9BhBkeoW3U7T4m66PJpVk=;
 b=CzGkiAifciYs3xIYmwjaVTWm1iVtaDXDDnihSBlBXYaQPo+H+tVpTTMPDM5FmL5sSd
 4GnzahGxbAeBOHr2tqr6qw14kLhmikbHO/dKwOb0qAToBPCaW5Qi7i7yIlZLyRX0XdP/
 tIt0lMxq7+19L+KWtyzqGV/CeOkuJ6Sl5O2poHknO99zqgMDcS8eyAafPxkkhau4dBuJ
 eEFFGt4GtXQ1JUQvll25vad3/q+UiahMgataHf6++GZyGGSb10K5YlfZ4AGktpaejPzm
 BP6s6Zpegmv8fZ6sGY1dt56Bm6TAlIHRrZvB3FWr7DQVcpX20bhtsiZCYQyOpDNy6lAe
 4YBQ==
X-Gm-Message-State: APuU4Z+mOTCXOmBFF+d4XFSwaSRq7SpmEDPe1Xa5VxYR9Se2ETJ4Hqfe
 1H21V21raE4mK8FIXmV8/dxfOITe6FTkFJpSvFYqLx3gNZwHCTVO5j9f3dzwr/bm2ppcbZAINmc
 gw+uIvmxjHMcEGd23xmv7XyTns+B7a8ELeuWqCsW30bcxtrdznAM0Du3H3w==
X-Gm-Gg: AZFdTZdqGl3MQVYLkSn2GljqmuzrhqoNLv3JVvl/aDhguCIVAVMputeA0P3/toaCEWE
 u+pBvbTv0Mit5c6681oFfEceBa1Wck1Bmxw4hbIONgIGNH1zWeB5HnlV9kpp7CeNLQq169jBGRf
 4jJEsg/8TRM7cQOM33p8XJJXkjsSdhY0QhTMlP6xWtbOJxp83hXc6O5ogMgsobMh6ef9L3IMd7M
 FtGu3qBVSnMgcJBQWn8LWkRr1SgZtgCoiLssUqpBZGo20jNieBbb8SNMN7ibY5WMn5JtTLZD5XT
 Wqprt78S4G3TLOUig/VCD+lCz+XyLMr94sFskiFM49hTyGsrT38Zq1NLBh3rgTI4r0DMDqoqowR
 OAWlH92tzmrK9HH5aVV7SHPdLdXF89R8VR/tZb2ePGHdFogHzQ22XVSFE/h2WjEaoQynhXK4uGJ
 fFYomP3IPgog1WZcz+ObviBoPnJ0bnSRpjz5I=
X-Received: by 2002:a05:620a:1a20:b0:944:4e6:85d8 with SMTP id
 af79cd13be357-949b3402288mr6669131785a.5.1796122339320; 
 Tue, 01 Dec 2026 02:52:19 -0800 (PST)
X-Received: by 2002:a05:620a:1a20:b0:944:4e6:85d8 with SMTP id
 af79cd13be357-949b3402288mr6669128685a.5.1796122338846; 
 Tue, 01 Dec 2026 02:52:18 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b205443sm74253114f8f.39.2026.12.01.02.52.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 02:52:18 -0800 (PST)
Message-ID: <47d32d01-1d6a-4838-aa46-4acd578b569a@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:52:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] virtio-console: skip NUL terminator in port name
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org,
 Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>
References: <20261130-fix-virtio-console-port-name-v1-1-9a48f86aebc6@linaro.org>
 <fa3f85c9-376a-4677-8755-5f846e5ad84a@oss.qualcomm.com>
 <CAAjaMXYrd17HC5k5hayWRhynAT7Neq-RpeCpFFry4v2OBjjxYA@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CAAjaMXYrd17HC5k5hayWRhynAT7Neq-RpeCpFFry4v2OBjjxYA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfXxTKcI9zekP3o
 hsw81PZfU47k5jBcw4wJFUE13D/vKFwBQfu1EEj2fgUQc0Xg9j0PAjegiZYrewU7CpcbzZUKJUq
 w6FXWGySymmqbdI8u9EvoYMwcXA8Aaw4xXFqHtkh3xPGh86qgJ7mmA/BqlQrZCuFUTZkhM9scE/
 VXMJHXEkJ329Q0m3WGZnK0uP6kiLdVEnXKw/TJkNGz9YjcTb2Q2NCpQ1o9r4U6HsBnQyeBByRWz
 suGzgT2ZtpY2PseLZwKQ4t2TZxF2BdSH+UIOfkGD6e+pNyQZeSAFh5zsNNJQlgYIR0sqgO/+4ka
 KUpAQ4w+HbeHlFXLPSeb3QDFvVcClDHn6A1V7m9KLNnKCUcl0m51Id0tjQYNVYqMIOTY8C7Jm1x
 bogeQu0sfpzyTG4oxN13JSL8MKcCde+1qDxnIuvbVFw6DOKmuoPvUEWO/oKXLmrO6An0CxplN6o
 Gxr2PvpK+B/OJVUjKCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MyBTYWx0ZWRfX8lrcTAVTjQFm
 5CU632h9A11lST1qT3F+Z8k5LjrTF9f+E4wjGvDRZuJv3m44dSiuaiGCHgLNiIZzrW4XBW9Stxf
 GXHr1iOV+6WB0UILLJyQwZlVKCBZqqg=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ea6e4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=hclEJGuDjfB6vxZmvAoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 6dkWUAVVlsDqu0Bxv5FzquoP2_dEZzJh
X-Proofpoint-GUID: 6dkWUAVVlsDqu0Bxv5FzquoP2_dEZzJh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010043
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

On 1/12/26 06:35, Manos Pitsidianakis wrote:
> On Mon, Nov 30, 2026 at 7:24 PM Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> On 30/11/26 14:07, Manos Pitsidianakis wrote:
>>> VIRTIO spec says:
>>>
>>>      VIRTIO_CONSOLE_PORT_NAME (7)
>>>
>>>         Sent by the device to give a tag to the port. This control command is immediately followed by the UTF-8 name of the port for identification within the guest (without a NUL terminator).
>>>
>>>     -  Section 5.3.6.2 Multiport Device Operation
>>>
>>
>> I adapted style as:
>>
>>       hw/virtio/virtio-console: skip NUL terminator in port name
>>
>>       VIRTIO spec says:
>>
>>          VIRTIO_CONSOLE_PORT_NAME (7)
>>
>>             Sent by the device to give a tag to the port. This control
>>             command is immediately followed by the UTF-8 name of the
>>             port for identification within the guest (without a NUL
>>             terminator).
>>
>>         -  Section 5.3.6.2 Multiport Device Operation
>>
>> but then I wondered about guest drivers already running and
>> being migrated, would that confuse them?

What about the migration question?

>> We could confirm
>> extending tests/qtest/virtio-serial-test.c coverage.
>>
>> Fixes: 160600fd137a ("virtio-serial-bus: Add a port 'name' property for
>> port discovery in guests")
>>
>>> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
>>> ---
>>>    hw/char/virtio-serial-bus.c | 3 +--
>>>    1 file changed, 1 insertion(+), 2 deletions(-)
>>>
>>> diff --git a/hw/char/virtio-serial-bus.c b/hw/char/virtio-serial-bus.c
>>> index 7fe90571249f1cbdb9a9d095f041d4e048ea506e..cfc48fc1d4ab625b60a59ed840f2f0eb0bd47629 100644
>>> --- a/hw/char/virtio-serial-bus.c
>>> +++ b/hw/char/virtio-serial-bus.c
>>> @@ -473,12 +473,11 @@ static void handle_control_message(VirtIOSerial *vser,
>>
>> Local var to have one single strlen call?
>>
>>     size_t name_len = strlen(port->name);
>>
>>     ...
>>     buffer_len = sizeof(cpkt) + name_len;
>>
>>>                virtio_stw_p(vdev, &cpkt.event, VIRTIO_CONSOLE_PORT_NAME);
>>>                virtio_stw_p(vdev, &cpkt.value, 1);
>>>
>>> -            buffer_len = sizeof(cpkt) + strlen(port->name) + 1;
>>> +            buffer_len = sizeof(cpkt) + strlen(port->name);
>>>                buffer = g_malloc(buffer_len);
>>>
>>>                memcpy(buffer, &cpkt, sizeof(cpkt));
>>>                memcpy(buffer + sizeof(cpkt), port->name, strlen(port->name));
>>> -            buffer[buffer_len - 1] = 0;
>>
>> We rather strpadcpy() which makes intent explicit:
>>
>>     strpadcpy(buffer + sizeof(cpkt), name_len, port->name, '\0');
>>
>>>
>>>                send_control_msg(vser, buffer, buffer_len);
>>>                g_free(buffer);
>>>
>>> ---
>>> base-commit: 9cda597a1a3903d090e8e55e23f5b8a859da88ab
>>> change-id: 20261130-fix-virtio-console-port-name-32be73542009
>>
>> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> Thanks Phil!
> 
> I purposefully kept the patch diff as small as possible because I just
> wanted to fix the bug and avoid any bikeshedding on refactoring. It's
> probably better to shape up the code in a different patch.

OK.

