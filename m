Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0299606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Cm0O0/a3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=K4lUMVB6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SkJhFEqp;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=adfKpAx+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GgjHDH1lP+1px9bav+2F+Y3J1AnrURPMWSmcVMgR2Mc=; b=Cm0O0/a3XQ63jxdwkHTIexUh4j
	qdKx7T5mzxDDTB7wL3yQjyNA32zDV+op2vR0eoXObVyxkCIb3xHq1O/sVhXH9CaBwg9f0eNaCThqD
	7PkJgz3uYdpQ6mKzBqjtZDn6zuoTwlA9Q6AzeCqudfC+ktsQFu3USwmZx+XBu+32MZ1Q=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYROb-000000004zh-1Hai;
	Tue, 01 Dec 2026 17:12:01 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYROZ-000000004za-3OV7
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:11:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dz+u3g3PFB6nKikrYybuUBB+CJl5Iv94Awu69fMRayU=; b=K4lUMVB6iaXNi+6oGJhEm9VsML
 T8G2/5ImIuz8aLiJJaVl+B9L9qfczzpFCNR5p85jT6ZPMe+h58dPL0TfP081kT9AzcJC5HrEcYqqq
 TUCP/738HAktVl141FwjStluBhRtzVO/lAtWCaSvYAqJ9M8MWXlVfu9ofTQ1EPWUpwqQ=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Dz+u3g3PFB6nKikrYybuUBB+CJl5Iv94Awu69fMRayU=; b=SkJhFEqpnDeaMF62lvCfwL0a5t
 OBJS+lUL55m0b5g3qujpTeRxxQX3QWQVnGqRp/dRhtgOPOETGxMf6Vf+f1WJ8GhMV52dJ1hDDOWJd
 vgliPoa1r1PLeMJzmTIIMADb/NwkypFjGyoXxetdr/ef2uWVXZZWpzVHw/dSUbCmMK6I=;
Received: from mail-wm1-f45.google.com ([209.85.128.45])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYROV-000000005LB-2nNK for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 17:11:59 +0000
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso85840905e9.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 09:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796145109; x=1796749909; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Dz+u3g3PFB6nKikrYybuUBB+CJl5Iv94Awu69fMRayU=;
 b=adfKpAx+zunsAp8IPG44XWjzHNWKdPw4OlkSZbtRD53lN0C5Af0le3LK2g/nGoG1jH
 qWomVBDuaT4PXlbbyBqJM5mqahjbuM4SMu6WO29CjXbCruJUHkBuG3Cacq6LPRRNwyp/
 7yWKbu4irfOJKZIbxrEJyaC/J5F6g1llvRi9dP6/HE97HZ0xmrbLEYd9iLv5mfV9bhSm
 /E4lgeOG2ErSgx318ah1uO/Vg/2V+DNEkERK0iXqi8QPpadmPkqbbaIDRcDnYMo1e3Tr
 7/M8jrbYD92KcIv48xGZ1Im9ofhq/eb8e3UIAwM93JHD+Q2t3czbkieC2pynVhN90dIf
 2W+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145109; x=1796749909;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Dz+u3g3PFB6nKikrYybuUBB+CJl5Iv94Awu69fMRayU=;
 b=p6MzFJY44T1qhf2Pdaufnu5wFNqHCk20f42Cee5CLMBnOhv08uJz6sUBKt/614NILr
 Qc5VMEvYp6ZCuQf+aZgZOa7cqZvuiWvSwDy1TvO+mb+zaLs/NG1PleqIulxFU0+yBeo0
 8wmZ3ahhwofPxODMzeCQ/P/3s/gclSewk1RguYX6ep0RNDROok24USzUUGzcH2SJINi/
 mspO/vX1770IrxYk1/30ySLJhAJ36jRp5u1n3gnkgKa/t3iW1KZBttgFp8BF259wFTVv
 eV3bysz7MpHydAa2FJmxQ6fRrSuDYKkdX1sR1gDlQOTVbM6kiJfGvy6NOCPQKqEUME5d
 zyhg==
X-Forwarded-Encrypted: i=1;
 AL+hErGQf7iSPfwHPBf2V5JK7UM36CMFZs6sHF3XXV/+ahekg/q+gip5yIghO7yXxckQa1R9mftjWFXSxkUG6ezQ@lists.sourceforge.net
X-Gm-Message-State: APuU4Z/zEGbWaiSF+Lwhiv7iK8Fn4ZetI10zWTJKDpSxguuoP6JTpROk
 HPZOdAlkjnRAQ1KJEZUaol8474JqiI+U0oef7Nbi8ITzf4Rhbi3Qwed4idoInk3AktHj8HcYIvi
 HDneRJITO8wYgCjmOq7iB4nfVZooeo/PAxJoo9gUdWDO37aZ/glgLH8JR4ZncZksKA+RU4HwVE1
 OpDF37hw==
X-Gm-Gg: AZFdTZcfUUaQVrHxfISFbs4zNcpdqLbMFYNm6B29oZyxptulId2oTa08HyuXwqxpJTh
 vENFKZlkW1xgfV4iA1EDY1tZEvoLMAz1yMp5m7/LbX1IcvS86H4CAVlvPhK5dxsSNVXF4hKxosm
 /hKOXEV5m/OXO734CMq2i4vkb2LWTZXrz0q9hbf8pFztHcCXEJ82SIxTQTHUp/ZTleqfgUjrOS2
 Y7FisqfORlTdUs6Fv6So+Vqu1tC3JEz/tsycExPhken5TY8CndwuWlPDnxJwrFE+pkmPNzBJF7Y
 tdW1mzU1iUK7MJfnZ1UiRzBQ7ogm6h5iQcCdXWGh8OXjv/5VSygUTKf3V4Kfykw2DqpkedVzfgi
 u+daRo0e7nOUKtO0NUOZ7u50Ksx+X2Tm+zNp1uS+PevpdR5QLcmOEWOIB54N+500Fm2mwQF/myb
 an/CPDb7sUGHcopypzb7kQ+l2pLk/oy9GFT0vN7VHGhVwtvqitVVSjhTiHn/d4C0OuYe3y1s+i2
 ihk/uJbonJ3keBivN4/B+4udqb1zgg7QRCFvEQgi5rSDaxvT2F3ZCSHHfm3XsuKD/ANMtEdPhCx
 1J+oIG9qtJXPYG5psH3oItUlSEnrMmlZVw/Gk9E9FGfPbVaBmpG3zJiIGtVE3h2CkO2zrGa6fVt
 hV36ROTxLEsO+33B1ZXw+0QZR9dTubtrKyGnk8SxVI86P+sjUA2IEaCOdp/krwU4c7Vf1SfiWWc
 mQMNSHEcR9eOCrWEvtWJJeM6GF1Ayml1ahlMc=
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bb88820e06mr758693335e9.26.1796145108886; 
 Tue, 01 Dec 2026 09:11:48 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865b1sm1047731675e9.5.2026.12.01.09.11.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 09:11:48 -0800 (PST)
X-Google-Original-From: "Frank Lichtenheld (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 17:11:46 +0000
To: Marvin Wunderlich <opidopiopi@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 8
X-Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8
X-Gerrit-Change-Number: 2148
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2148?usp=email>
X-Gerrit-Commit: 23523b26a61933863981bb3752e320d1a13fa109
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 17:11:46 +0000
In-Reply-To: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
References: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDU5NDM3MDAwLkkwOWU1NTA4NWNkZTZkYmMwMDQwZTExMWE0MjEyODUyN2Q1OTgzMmI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <232f932e3d3d8fa859c41b7eb88b68b8673f1c42-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYROV-000000005LB-2nNK
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Implement multiline
 responses for pkcs11-id commands
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Frank Lichtenheld \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: frank@lichtenheld.com, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 opidopiopi@gmail.com, openvpn-devel@lists.sourceforge.net, yura.uddr@gmail.com,
 gert@greenie.muc.de
Cc: "Frank Lichtenheld \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============0099166225172320258=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0099166225172320258==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="vwrvYpD6Ey4="; charset=UTF-8

--vwrvYpD6Ey4=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Marvin Wunderlich, Selv=
a Nair, Yuriy Darnobyt=2E

Frank Lichtenheld has posted comments on this ch=
ange by Marvin Wunderlich=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2=
148?usp=3Demail )

Change subject: Implement multiline responses for pkcs11=
-id commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=



Patch Set 8: Code-Review-1

(3 comments)

Patchset:

PS8: 
cppcheck comp=
lains about wrong format strings


File src/openvpn/manage=2Ec:

https://ge=
rrit=2Eopenvpn=2Enet/c/openvpn/+/2148/comment/3fc7a28c_0f34ea57?usp=3Demail=
 :
PS8, Line 941:                 msg(M_CLIENT, "%u,%s,%s", i, id, base64);=

```suggestion
                msg(M_CLIENT, "%d,%s,%s", i, id, base64);
``=
`


https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148/comment/91d77523_2e7e62=
70?usp=3Demail :
PS8, Line 946:                 msg(M_CLIENT, "ERROR: Faile=
d to load PKCS#11 id at index: %u", i);
```suggestion
                msg(M=
_CLIENT, "ERROR: Failed to load PKCS#11 id at index: %d", i);
```



-- 
To=
 view, visit https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail
To=
 unsubscribe, or for help writing mail filters, visit https://gerrit=2Eopen=
vpn=2Enet/settings?usp=3Demail

Gerrit-MessageType: comment
Gerrit-Project:=
 openvpn
Gerrit-Branch: master
Gerrit-Change-Id: I09e55085cde6dbc0040e111a4=
2128527d59832b8
Gerrit-Change-Number: 2148
Gerrit-PatchSet: 8
Gerrit-Owner:=
 Marvin Wunderlich <opidopiopi@gmail=2Ecom>
Gerrit-Reviewer: Arne Schwabe <=
arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank Lichtenheld <frank@licht=
enheld=2Ecom>
Gerrit-Reviewer: Gert Doering <gert@greenie=2Emuc=2Ede>
Gerri=
t-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom>
Gerrit-CC: Yuriy Darnobyt=
 <yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2E=
sourceforge=2Enet>
Gerrit-Attention: Selva Nair <selva=2Enair@gmail=2Ecom>
=
Gerrit-Attention: Marvin Wunderlich <opidopiopi@gmail=2Ecom>
Gerrit-Attenti=
on: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Yuriy Darno=
byt <yura=2Euddr@gmail=2Ecom>
Gerrit-Comment-Date: Tue, 01 Dec 2026 17:11:4=
6 +0000
Gerrit-HasComments: Yes
Gerrit-Has-Labels: Yes

--vwrvYpD6Ey4=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Marvin Wunderlich, Selva Nair, Yuriy Da=
rnobyt=2E </p>
<p>Frank Lichtenheld has posted comments on this change by M=
arvin Wunderlich=2E</p><p>Patch set 8:<span style=3D"border-radius: 3px; di=
splay: inline-block; margin: 0 2px; padding: 4px;background-color: #ffd4d4;=
">Code-Review -1</span></p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2148?usp=3Demail">View Change</a></p><p>3 comments:</p><ul style=
=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0;"><p>=
Patchset:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margi=
n: 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"htt=
ps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?tab=3Dcomments&amp;usp=3Demail=
">Patch Set #8:</a> </p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">cppcheck complains about wrong format strings</p><=
/li></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/mana=
ge=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin:=
 0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https=
://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148/comment/3fc7a28c_0f34ea57?usp=3D=
email">Patch Set #8, Line 941:</a> <code style=3D"font-family:monospace,mon=
ospace">                msg(M_CLIENT, &quot;%u,%s,%s&quot;, i, id, base64);=
</code></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace;=
 white-space: pre-wrap;">```suggestion<br>                msg(M_CLIENT, &qu=
ot;%d,%s,%s&quot;, i, id, base64);<br>```</pre></li><li style=3D"margin: 0;=
 padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148/comment/91d77523_2e7e6270?usp=3Dema=
il">Patch Set #8, Line 946:</a> <code style=3D"font-family:monospace,monosp=
ace">                msg(M_CLIENT, &quot;ERROR: Failed to load PKCS#11 id a=
t index: %u&quot;, i);</code></p><pre class=3D"blocks" style=3D"font-family=
: monospace,monospace; white-space: pre-wrap;">```suggestion<br>           =
     msg(M_CLIENT, &quot;ERROR: Failed to load PKCS#11 id at index: %d&quot=
;, i);<br>```</pre></li></ul></li></ul><p>To view, visit <a href=3D"https:/=
/gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail">change 2148</a>=2E To=
 unsubscribe, or for help writing mail filters, visit <a href=3D"https://ge=
rrit=2Eopenvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscop=
e itemtype=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"=
action" itemtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" =
href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail"/><meta=
 itemprop=3D"name" content=3D"View Change"/></div></div>

<div style=3D"dis=
play:none"> Gerrit-MessageType: comment </div>
<div style=3D"display:none">=
 Gerrit-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch:=
 master </div>
<div style=3D"display:none"> Gerrit-Change-Id: I09e55085cde6=
dbc0040e111a42128527d59832b8 </div>
<div style=3D"display:none"> Gerrit-Cha=
nge-Number: 2148 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 8 </d=
iv>
<div style=3D"display:none"> Gerrit-Owner: Marvin Wunderlich &lt;opidop=
iopi@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: A=
rne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display=
:none"> Gerrit-Reviewer: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; =
</div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doering &lt;gert@=
greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer:=
 Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-CC: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=3D"displa=
y:none"> Gerrit-Attention: Marvin Wunderlich &lt;opidopiopi@gmail=2Ecom&gt;=
 </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Atte=
ntion: Yuriy Darnobyt &lt;yura=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"=
display:none"> Gerrit-Comment-Date: Tue, 01 Dec 2026 17:11:46 +0000 </div>
=
<div style=3D"display:none"> Gerrit-HasComments: Yes </div>
<div style=3D"d=
isplay:none"> Gerrit-Has-Labels: Yes </div>

</body></html>
--vwrvYpD6Ey4=--


--===============0099166225172320258==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============0099166225172320258==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============0099166225172320258==--

